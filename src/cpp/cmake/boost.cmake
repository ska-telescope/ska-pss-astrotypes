option(USE_THIRDPARTY_BOOST "Force the use of the included boost, even if a system install is present" false)

if(NOT PSS_ASTROTYPES_BOOST_GUARD_VAR)
    set(PSS_ASTROTYPES_BOOST_GUARD_VAR TRUE)
else()
    return()
endif()

# Check if the user wants to use the included boost, regardless of if they have a existing install
if(NOT USE_THIRDPARTY_BOOST)
    if(NOT Boost_FOUND)
        # CMake >= 3.30 removes FindBoost (CMP0167); use the BoostConfig.cmake shipped with Boost >= 1.70 instead.
        # Guarded because older CMake versions do not know this policy.
        if(POLICY CMP0167)
            cmake_policy(SET CMP0167 NEW)
        endif()
        message(STATUS "Checking for an installed boost...")
        # Check for an existing boost install
        find_package(Boost QUIET)
        if(Boost_FOUND)
            message(STATUS "External Boost found (version ${Boost_MAJOR_VERSION}.${Boost_MINOR_VERSION})")
        else()
            message(STATUS "External Boost not found! Defaulting to thirdparty boost/units...")
        endif()
    endif()
endif()

# If no boost install is found, use the included third-party boost/units
if(NOT Boost_FOUND)
    set(_thirdparty_boost_dir "${CMAKE_CURRENT_SOURCE_DIR}/thirdparty/boost/1.65")
    if(NOT EXISTS "${_thirdparty_boost_dir}/boost/units/quantity.hpp")
        message(FATAL_ERROR "No Boost install found and thirdparty boost/units missing from ${_thirdparty_boost_dir}")
    endif()
    message(STATUS "Using thirdparty boost.")
    # boost::units is header-only, so the thirdparty copy provides headers only (no Boost_LIBRARIES)
    set(Boost_FOUND TRUE)
    set(Boost_INCLUDE_DIRS "${_thirdparty_boost_dir}")
    set(Boost_MAJOR_VERSION 1)
    set(Boost_MINOR_VERSION 65)
endif()

# Set some variables to match the CMake conventions found in doc/cmake_conventions.md
set(BOOST_FOUND ${Boost_FOUND})
set(BOOST_INCLUDE_DIRS ${Boost_INCLUDE_DIRS})
set(BOOST_LIBRARIES ${Boost_LIBRARIES})
set(BOOST_MAJOR_VERSION ${Boost_MAJOR_VERSION})
set(BOOST_MINOR_VERSION ${Boost_MINOR_VERSION})
