From: "PlumpMath" <PlumpMath@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ifcopenshell out of date
Date: Mon, 13 Dec 2021 06:11:15 +0000
Message-ID: <150504.c992140660@nixpkgs.nixlore.dev>
In-Reply-To: <150504@nixpkgs.nixlore.dev>
References: <150504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/150504#issuecomment-992140660
X-GitHub-Login: PlumpMath
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/22yr9x8hrazpvz74ls5xm2mdwl4damkd-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file source/win/vs-cfg.cmd
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
fixing cmake files...
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DCMAKE_SKIP_BUILD_RPATH=ON -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/0gzx3hzvrxx07w3hf0ppkhpimnprjvjb-python3.9-ifcopenshell-211211/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/0gzx3hzvrxx07w3hf0ppkhpimnprjvjb-python3.9-ifcopenshell-211211/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/0gzx3hzvrxx07w3hf0ppkhpimnprjvjb-python3.9-ifcopenshell-211211/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/0gzx3hzvrxx07w3hf0ppkhpimnprjvjb-python3.9-ifcopenshell-211211/share/doc/IfcOpenShell -DCMAKE_INSTALL_INFODIR=/nix/store/0gzx3hzvrxx07w3hf0ppkhpimnprjvjb-python3.9-ifcopenshell-211211/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/0gzx3hzvrxx07w3hf0ppkhpimnprjvjb-python3.9-ifcopenshell-211211/share/man -DCMAKE_INSTALL_OLDINCLUDEDIR=/nix/store/0gzx3hzvrxx07w3hf0ppkhpimnprjvjb-python3.9-ifcopenshell-211211/include -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/0gzx3hzvrxx07w3hf0ppkhpimnprjvjb-python3.9-ifcopenshell-211211/include -DCMAKE_INSTALL_SBINDIR=/nix/store/0gzx3hzvrxx07w3hf0ppkhpimnprjvjb-python3.9-ifcopenshell-211211/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/0gzx3hzvrxx07w3hf0ppkhpimnprjvjb-python3.9-ifcopenshell-211211/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/0gzx3hzvrxx07w3hf0ppkhpimnprjvjb-python3.9-ifcopenshell-211211/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_OSX_SYSROOT= -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/bx4prwlqjf856w4swv6vdz7v9avhwixy-cctools-binutils-darwin-949.0.1/bin/strip -DCMAKE_RANLIB=/nix/store/bx4prwlqjf856w4swv6vdz7v9avhwixy-cctools-binutils-darwin-949.0.1/bin/ranlib -DCMAKE_AR=/nix/store/bx4prwlqjf856w4swv6vdz7v9avhwixy-cctools-binutils-darwin-949.0.1/bin/ar -DCMAKE_C_COMPILER=clang -DCMAKE_CXX_COMPILER=clang++ -DCMAKE_INSTALL_PREFIX=/nix/store/0gzx3hzvrxx07w3hf0ppkhpimnprjvjb-python3.9-ifcopenshell-211211 -DOCC_INCLUDE_DIR=/nix/store/rg3gnpl0l4ksd7g0fmx8zx4n8rnybyhv-opencascade-occt-7.5.1/include/opencascade -DOCC_LIBRARY_DIR=/nix/store/rg3gnpl0l4ksd7g0fmx8zx4n8rnybyhv-opencascade-occt-7.5.1/lib -DOPENCOLLADA_INCLUDE_DIR=/nix/store/22m091rlxhcgd83i4w6vc40raq2zli1x-opencollada-1.6.68/include/opencollada -DOPENCOLLADA_LIBRARY_DIR=/nix/store/22m091rlxhcgd83i4w6vc40raq2zli1x-opencollada-1.6.68/lib/opencollada -DGMP_LIBRARY_DIR=/nix/store/pfnc51sa45vnb9xbap75srkwdlk1ka0h-gmp-6.2.1/lib -DCGAL_INCLUDE_DIR=/nix/store/7l4sscn4qbc6jbc57m2nihjcz02ab32a-cgal-5.3/include/CGAL -DMPFR_LIBRARY_DIR=/nix/store/6qhbl2qzsac3qrpqf4g5ixq4nqzrqclv-mpfr-4.1.0/lib -DUSERSPACE_PYTHON_PREFIX=ON -DLIBXML2_INCLUDE_DIR=/nix/store/57rkh3xf861hsgvn573hln6jwav6kahp-libxml2-2.9.12-dev/include/libxml2 -DLIBXML2_LIBRARIES=/nix/store/cl7ga66hqqkq0dqc2grgccm6hf00z3s8-libxml2-2.9.12/lib/libxml2.dylib -DBoost_INCLUDE_DIR=/nix/store/2nrylk1178g2zrkq67p973nrx7yaplxw-boost-1.75.0-dev/include -DBoost_LIBRARY_DIR=/nix/store/2nrylk1178g2zrkq67p973nrx7yaplxw-boost-1.75.0-dev/lib 
-- The C compiler identification is Clang 7.1.0
-- The CXX compiler identification is Clang 7.1.0
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/gsfxxazc51sx6vjdrz6cq8s19x7h5mwh-clang-wrapper-7.1.0/bin/clang - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/gsfxxazc51sx6vjdrz6cq8s19x7h5mwh-clang-wrapper-7.1.0/bin/clang++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
[0mCMake Deprecation Warning at CMakeLists.txt:28 (cmake_policy):
  The OLD behavior for policy CMP0078 will be removed from a future version
  of CMake.

  The cmake-policies(7) manual explains that the OLD behaviors of all
  policies are deprecated and that a policy should be set to OLD only under
  specific short-term circumstances.  Projects should be ported to the NEW
  behavior and not rely on setting a policy to OLD.

[0m
-- BINDIR: /nix/store/0gzx3hzvrxx07w3hf0ppkhpimnprjvjb-python3.9-ifcopenshell-211211/bin
-- INCLUDEDIR: /nix/store/0gzx3hzvrxx07w3hf0ppkhpimnprjvjb-python3.9-ifcopenshell-211211/include
-- LIBDIR: /nix/store/0gzx3hzvrxx07w3hf0ppkhpimnprjvjb-python3.9-ifcopenshell-211211/lib
-- Found LibXml2: /nix/store/cl7ga66hqqkq0dqc2grgccm6hf00z3s8-libxml2-2.9.12/lib/libxml2.dylib (found version "2.9.12") 
-- Found Boost: /nix/store/2nrylk1178g2zrkq67p973nrx7yaplxw-boost-1.75.0-dev/lib/cmake/Boost-1.75.0/BoostConfig.cmake (found version "1.75.0") found components: system program_options regex thread date_time 
-- Boost include files found in /nix/store/2nrylk1178g2zrkq67p973nrx7yaplxw-boost-1.75.0-dev/include
-- Boost libraries found in /nix/store/dzybhz8x2pld7vhq27wb9iq6jiq95zqd-boost-1.75.0/lib
-- Looking for Open CASCADE include files in: /nix/store/rg3gnpl0l4ksd7g0fmx8zx4n8rnybyhv-opencascade-occt-7.5.1/include/opencascade
-- Looking for Open CASCADE library files in: /nix/store/rg3gnpl0l4ksd7g0fmx8zx4n8rnybyhv-opencascade-occt-7.5.1/lib
-- Required Open Cascade Library files found
-- OpenCOLLADA library files found
-- OpenCOLLADA header files found
-- No HDF5 include directory specified
-- No HDF5 library directory specified
-- Found Threads: TRUE  
-- Found SWIG: /nix/store/jamscvy839nsp2vvvbvbvgi0zqafs5s4-swig-3.0.12/bin/swig (found version "3.0.12")  
-- Found PythonLibs: /nix/store/x0fw0l4d6zwgfdwbpp23iwhm3c6a1hh3-python3-3.9.6/lib/libpython3.9.dylib (found version "3.9.6") 
-- Found PythonInterp: /nix/store/x0fw0l4d6zwgfdwbpp23iwhm3c6a1hh3-python3-3.9.6/bin/python3.9 (found version "3.9.6") 
[0mCMake Deprecation Warning at /tmp/nix-build-python3.9-ifcopenshell-211211.drv-0/source/src/svgfill/CMakeLists.txt:1 (cmake_minimum_required):
  Compatibility with CMake < 2.8.12 will be removed from a future version of
  CMake.

  Update the VERSION argument <min> value or use a ...<max> suffix to tell
  CMake that the project does not need compatibility with older versions.

[0m
[33mCMake Warning (dev) at /tmp/nix-build-python3.9-ifcopenshell-211211.drv-0/source/src/svgfill/CMakeLists.txt:6 (project):
  Policy CMP0048 is not set: project() command manages VERSION variables.
  Run "cmake --help-policy CMP0048" for policy details.  Use the cmake_policy
  command to set the policy and suppress this warning.

  The following variable(s) would be set to empty:

    PROJECT_VERSION
    PROJECT_VERSION_MAJOR
    PROJECT_VERSION_MINOR
    PROJECT_VERSION_PATCH
This warning is for project developers.  Use -Wno-dev to suppress it.
[0m
-- Looking for CGAL include files in: /nix/store/7l4sscn4qbc6jbc57m2nihjcz02ab32a-cgal-5.3/include/CGAL
-- Found Boost: /nix/store/2nrylk1178g2zrkq67p973nrx7yaplxw-boost-1.75.0-dev/lib/cmake/Boost-1.75.0/BoostConfig.cmake (found version "1.75.0")  
-- Boost include files found in /nix/store/2nrylk1178g2zrkq67p973nrx7yaplxw-boost-1.75.0-dev/include
-- Configuring done
-- Generating done
[33mCMake Warning:
  Manually-specified variables were not used by the project:

    BUILD_TESTING
    Boost_LIBRARY_DIR
    CMAKE_EXPORT_NO_PACKAGE_REGISTRY

[0m
-- Build files have been written to: /tmp/nix-build-python3.9-ifcopenshell-211211.drv-0/source/cmake/build
cmake: enabled parallel building
@nix { "action": "setPhase", "phase": "buildPhase" }
building
build flags: -j16 -l16 SHELL=/nix/store/r42x7q316gznkm5y9b0cl4564g174zyl-bash-5.1-p8/bin/bash
[35m[1mScanning dependencies of target ifcopenshell_wrapper_swig_compilation[0m
[  1%] [32mBuilding CXX object svgfill/CMakeFiles/libsvgfill.dir/src/svgfill.cpp.o[0m
[  2%] [32mBuilding CXX object CMakeFiles/IfcParse.dir/tmp/nix-build-python3.9-ifcopenshell-211211.drv-0/source/src/ifcparse/IfcCharacterDecoder.cpp.o[0m
[  3%] [32mBuilding CXX object CMakeFiles/IfcParse.dir/tmp/nix-build-python3.9-ifcopenshell-211211.drv-0/source/src/ifcparse/IfcGlobalId.cpp.o[0m
[  3%] [32mBuilding CXX object CMakeFiles/IfcParse.dir/tmp/nix-build-python3.9-ifcopenshell-211211.drv-0/source/src/ifcparse/IfcHierarchyHelper.cpp.o[0m
[  4%] [32mBuilding CXX object CMakeFiles/IfcParse.dir/tmp/nix-build-python3.9-ifcopenshell-211211.drv-0/source/src/ifcparse/IfcParse.cpp.o[0m
[  4%] [32mBuilding CXX object CMakeFiles/IfcParse.dir/tmp/nix-build-python3.9-ifcopenshell-211211.drv-0/source/src/ifcparse/IfcLogger.cpp.o[0m
[  5%] [32mBuilding CXX object CMakeFiles/IfcParse.dir/tmp/nix-build-python3.9-ifcopenshell-211211.drv-0/source/src/ifcparse/IfcSIPrefix.cpp.o[0m
[  6%] [32mBuilding CXX object CMakeFiles/IfcParse.dir/tmp/nix-build-python3.9-ifcopenshell-211211.drv-0/source/src/ifcparse/IfcSchema.cpp.o[0m
[  6%] [32mBuilding CXX object CMakeFiles/IfcParse.dir/tmp/nix-build-python3.9-ifcopenshell-211211.drv-0/source/src/ifcparse/IfcSpfHeader.cpp.o[0m
[  7%] [32mBuilding CXX object CMakeFiles/IfcParse.dir/tmp/nix-build-python3.9-ifcopenshell-211211.drv-0/source/src/ifcparse/IfcUtil.cpp.o[0m
[  7%] [32mBuilding CXX object CMakeFiles/IfcParse.dir/tmp/nix-build-python3.9-ifcopenshell-211211.drv-0/source/src/ifcparse/IfcWrite.cpp.o[0m
[  8%] [32mBuilding CXX object CMakeFiles/IfcParse.dir/tmp/nix-build-python3.9-ifcopenshell-211211.drv-0/source/src/ifcparse/Ifc2x3-schema.cpp.o[0m
[  9%] [32mBuilding CXX object CMakeFiles/IfcParse.dir/tmp/nix-build-python3.9-ifcopenshell-211211.drv-0/source/src/ifcparse/parse_ifcxml.cpp.o[0m
[  9%] [32mBuilding CXX object CMakeFiles/IfcParse.dir/tmp/nix-build-python3.9-ifcopenshell-211211.drv-0/source/src/ifcparse/Ifc2x3.cpp.o[0m
[ 10%] [32mBuilding CXX object CMakeFiles/IfcParse.dir/tmp/nix-build-python3.9-ifcopenshell-211211.drv-0/source/src/ifcparse/Ifc4.cpp.o[0m
[ 10%] [34m[1mSwig compile IfcPython.i for python[0m
In file included from /tmp/nix-build-python3.9-ifcopenshell-211211.drv-0/source/src/svgfill/src/svgfill.cpp:23:
In file included from /nix/store/57rkh3xf861hsgvn573hln6jwav6kahp-libxml2-2.9.12-dev/include/libxml2/libxml/parser.h:16:
In file included from /nix/store/57rkh3xf861hsgvn573hln6jwav6kahp-libxml2-2.9.12-dev/include/libxml2/libxml/tree.h:333:
In file included from /nix/store/57rkh3xf861hsgvn573hln6jwav6kahp-libxml2-2.9.12-dev/include/libxml2/libxml/xmlregexp.h:43:
In file included from /nix/store/57rkh3xf861hsgvn573hln6jwav6kahp-libxml2-2.9.12-dev/include/libxml2/libxml/dict.h:14:
[1m/nix/store/7l4sscn4qbc6jbc57m2nihjcz02ab32a-cgal-5.3/include/CGAL/stddef.h:10:2: [0m[0;1;31merror: [0m[1mYou have added .../path/to/CGAL-x.y/include/CGAL to the INCLUDE path. You should use .../path/to/CGAL-x.y/include instead.[0m
#error You have added .../path/to/CGAL-x.y/include/CGAL to the INCLUDE path. You should use .../path/to/CGAL-x.y/include instead.
[0;1;32m ^
[0m/tmp/nix-build-python3.9-ifcopenshell-211211.drv-0/source/src/ifcwrap/../ifcparse/IfcFile.h:103: Warning 383: operator++ ignored
/tmp/nix-build-python3.9-ifcopenshell-211211.drv-0/source/src/ifcwrap/../ifcparse/IfcFile.h:107: Warning 383: operator++ ignored
/tmp/nix-build-python3.9-ifcopenshell-211211.drv-0/source/src/ifcwrap/../ifcparse/IfcFile.h:321: Warning 317: Specialization of non-template 'iterator_traits'.
/tmp/nix-build-python3.9-ifcopenshell-211211.drv-0/source/src/ifcwrap/../ifcparse/IfcSchema.h:60: Warning 314: 'is' is a python keyword, renaming to '_is'
/tmp/nix-build-python3.9-ifcopenshell-211211.drv-0/source/src/ifcwrap/../ifcparse/IfcSchema.h:61: Warning 314: 'is' is a python keyword, renaming to '_is'
/tmp/nix-build-python3.9-ifcopenshell-211211.drv-0/source/src/ifcwrap/../ifcparse/IfcSchema.h:75: Warning 314: 'is' is a python keyword, renaming to '_is'
/tmp/nix-build-python3.9-ifcopenshell-211211.drv-0/source/src/ifcwrap/../ifcparse/IfcSchema.h:76: Warning 314: 'is' is a python keyword, renaming to '_is'
/tmp/nix-build-python3.9-ifcopenshell-211211.drv-0/source/src/ifcwrap/../ifcparse/IfcSchema.h:142: Warning 314: 'is' is a python keyword, renaming to '_is'
/tmp/nix-build-python3.9-ifcopenshell-211211.drv-0/source/src/ifcwrap/../ifcparse/IfcSchema.h:143: Warning 314: 'is' is a python keyword, renaming to '_is'
/tmp/nix-build-python3.9-ifcopenshell-211211.drv-0/source/src/ifcwrap/../ifcparse/IfcSchema.h:255: Warning 325: Nested class not currently supported (attribute_by_name_cmp ignored)
/tmp/nix-build-python3.9-ifcopenshell-211211.drv-0/source/src/ifcwrap/../ifcparse/IfcSchema.h:282: Warning 314: 'is' is a python keyword, renaming to '_is'
/tmp/nix-build-python3.9-ifcopenshell-211211.drv-0/source/src/ifcwrap/../ifcparse/IfcSchema.h:288: Warning 314: 'is' is a python keyword, renaming to '_is'
/tmp/nix-build-python3.9-ifcopenshell-211211.drv-0/source/src/ifcwrap/../ifcgeom_schema_agnostic/GeometrySerializer.h:102: Warning 401: Nothing known about base class 'Serializer'. Ignored.
/tmp/nix-build-python3.9-ifcopenshell-211211.drv-0/source/src/ifcwrap/../ifcgeom/IfcGeomTree.h:366: Warning 401: Nothing known about base class 'impl::tree< IfcUtil::IfcBaseEntity * >'. Ignored.
/tmp/nix-build-python3.9-ifcopenshell-211211.drv-0/source/src/ifcwrap/../ifcgeom/IfcGeomTree.h:366: Warning 401: Maybe you forgot to instantiate 'impl::tree< IfcUtil::IfcBaseEntity * >' using %template.
In file included from /tmp/nix-build-python3.9-ifcopenshell-211211.drv-0/source/src/svgfill/src/svgfill.cpp:25:
In file included from /tmp/nix-build-python3.9-ifcopenshell-211211.drv-0/source/src/svgfill/3rdparty/svgpp/include/svgpp/svgpp.hpp:1:
In file included from /tmp/nix-build-python3.9-ifcopenshell-211211.drv-0/source/src/svgfill/3rdparty/svgpp/include/svgpp/document_traversal.hpp:10:
In file included from /tmp/nix-build-python3.9-ifcopenshell-211211.drv-0/source/src/svgfill/3rdparty/svgpp/include/svgpp/attribute_traversal/attribute_traversal.hpp:10:
In file included from /tmp/nix-build-python3.9-ifcopenshell-211211.drv-0/source/src/svgfill/3rdparty/svgpp/include/svgpp/attribute_traversal/prioritized.hpp:12:
In file included from /tmp/nix-build-python3.9-ifcopenshell-211211.drv-0/source/src/svgfill/3rdparty/svgpp/include/svgpp/detail/attribute_name_to_id.hpp:10:
In file included from /tmp/nix-build-python3.9-ifcopenshell-211211.drv-0/source/src/svgfill/3rdparty/svgpp/include/svgpp/detail/names_dictionary.hpp:19:
In file included from include/boost/algorithm/string/case_conv.hpp:24:
[1minclude/boost/algorithm/string/detail/case_conv.hpp:117:30: [0m[0;1;31merror: [0m[1mno member named 'make_transform_iterator' in namespace 'boost'; did you mean 'make_reverse_iterator'?[0m
                    ::boost::make_transform_iterator(
[0;1;32m                    ~~~~~~~~~^
[0m[1minclude/boost/iterator/reverse_iterator.hpp:73:18: [0m[0;1;30mnote: [0m'make_reverse_iterator' declared here[0m
using iterators::make_reverse_iterator;
[0;1;32m                 ^
[0mIn file included from /tmp/nix-build-python3.9-ifcopenshell-211211.drv-0/source/src/svgfill/src/svgfill.cpp:25:
In file included from /tmp/nix-build-python3.9-ifcopenshell-211211.drv-0/source/src/svgfill/3rdparty/svgpp/include/svgpp/svgpp.hpp:1:
In file included from /tmp/nix-build-python3.9-ifcopenshell-211211.drv-0/source/src/svgfill/3rdparty/svgpp/include/svgpp/document_traversal.hpp:10:
In file included from /tmp/nix-build-python3.9-ifcopenshell-211211.drv-0/source/src/svgfill/3rdparty/svgpp/include/svgpp/attribute_traversal/attribute_traversal.hpp:10:
In file included from /tmp/nix-build-python3.9-ifcopenshell-211211.drv-0/source/src/svgfill/3rdparty/svgpp/include/svgpp/attribute_traversal/prioritized.hpp:12:
In file included from /tmp/nix-build-python3.9-ifcopenshell-211211.drv-0/source/src/svgfill/3rdparty/svgpp/include/svgpp/detail/attribute_name_to_id.hpp:10:
In file included from /tmp/nix-build-python3.9-ifcopenshell-211211.drv-0/source/src/svgfill/3rdparty/svgpp/include/svgpp/detail/names_dictionary.hpp:19:
In file included from include/boost/algorithm/string/case_conv.hpp:24:
[1minclude/boost/algorithm/string/detail/case_conv.hpp:120:30: [0m[0;1;31merror: [0m[1mno member named 'make_transform_iterator' in namespace 'boost'; did you mean 'make_reverse_iterator'?[0m
                    ::boost::make_transform_iterator(
[0;1;32m                    ~~~~~~~~~^
[0m[1minclude/boost/iterator/reverse_iterator.hpp:73:18: [0m[0;1;30mnote: [0m'make_reverse_iterator' declared here[0m
using iterators::make_reverse_iterator;
[0;1;32m                 ^
[0m/tmp/nix-build-python3.9-ifcopenshell-211211.drv-0/source/src/ifcwrap/IfcGeomWrapper.i:202: Warning 740: Whitespace indentation is inconsistent compared to earlier lines (line 5 of %pythoncode or %insert("python") block)
/tmp/nix-build-python3.9-ifcopenshell-211211.drv-0/source/src/ifcwrap/IfcGeomWrapper.i:202: Warning 740: Whitespace indentation is inconsistent compared to earlier lines (line 6 of %pythoncode or %insert("python") block)
/tmp/nix-build-python3.9-ifcopenshell-211211.drv-0/source/src/ifcwrap/IfcGeomWrapper.i:202: Warning 740: Whitespace indentation is inconsistent compared to earlier lines (line 7 of %pythoncode or %insert("python") block)
In file included from /tmp/nix-build-python3.9-ifcopenshell-211211.drv-0/source/src/svgfill/src/svgfill.cpp:25:
In file included from /tmp/nix-build-python3.9-ifcopenshell-211211.drv-0/source/src/svgfill/3rdparty/svgpp/include/svgpp/svgpp.hpp:1:
In file included from /tmp/nix-build-python3.9-ifcopenshell-211211.drv-0/source/src/svgfill/3rdparty/svgpp/include/svgpp/document_traversal.hpp:10:
In file included from /tmp/nix-build-python3.9-ifcopenshell-211211.drv-0/source/src/svgfill/3rdparty/svgpp/include/svgpp/attribute_traversal/attribute_traversal.hpp:10:
In file included from /tmp/nix-build-python3.9-ifcopenshell-211211.drv-0/source/src/svgfill/3rdparty/svgpp/include/svgpp/attribute_traversal/prioritized.hpp:16:
In file included from /tmp/nix-build-python3.9-ifcopenshell-211211.drv-0/source/src/svgfill/3rdparty/svgpp/include/svgpp/policy/error.hpp:10:
In file included from include/boost/exception/all.hpp:10:
In file included from include/boost/exception/diagnostic_information.hpp:10:
In file included from include/boost/exception/get_error_info.hpp:12:
In file included from include/boost/exception/detail/type_info.hpp:10:
In file included from include/boost/core/typeinfo.hpp:135:
In file included from include/boost/core/demangle.hpp:32:
In file included from /nix/store/fs55pndyzq43sqj7bb7zl7dagkdqvqa2-libcxxabi-7.1.0-dev/include/cxxabi.h:18:
[1m/nix/store/7l4sscn4qbc6jbc57m2nihjcz02ab32a-cgal-5.3/include/CGAL/stddef.h:10:2: [0m[0;1;31merror: [0m[1mYou have added .../path/to/CGAL-x.y/include/CGAL to the INCLUDE path. You should use .../path/to/CGAL-x.y/include instead.[0m
#error You have added .../path/to/CGAL-x.y/include/CGAL to the INCLUDE path. You should use .../path/to/CGAL-x.y/include instead.
[0;1;32m ^
[0mIn file included from /tmp/nix-build-python3.9-ifcopenshell-211211.drv-0/source/src/svgfill/src/svgfill.cpp:25:
In file included from /tmp/nix-build-python3.9-ifcopenshell-211211.drv-0/source/src/svgfill/3rdparty/svgpp/include/svgpp/svgpp.hpp:1:
In file included from /tmp/nix-build-python3.9-ifcopenshell-211211.drv-0/source/src/svgfill/3rdparty/svgpp/include/svgpp/document_traversal.hpp:11:
In file included from /tmp/nix-build-python3.9-ifcopenshell-211211.drv-0/source/src/svgfill/3rdparty/svgpp/include/svgpp/attribute_dispatcher.hpp:11:
In file included from /tmp/nix-build-python3.9-ifcopenshell-211211.drv-0/source/src/svgfill/3rdparty/svgpp/include/svgpp/adapter/basic_shapes.hpp:11:
In file included from /tmp/nix-build-python3.9-ifcopenshell-211211.drv-0/source/src/svgfill/3rdparty/svgpp/include/svgpp/adapter/rect.hpp:10:
In file included from /tmp/nix-build-python3.9-ifcopenshell-211211.drv-0/source/src/svgfill/3rdparty/svgpp/include/svgpp/adapter/path.hpp:17:
In file included from /tmp/nix-build-python3.9-ifcopenshell-211211.drv-0/source/src/svgfill/3rdparty/svgpp/include/svgpp/detail/adapt_context.hpp:10:
In file included from /tmp/nix-build-python3.9-ifcopenshell-211211.drv-0/source/src/svgfill/3rdparty/svgpp/include/svgpp/policy/detail/default_policies.hpp:10:
In file included from /tmp/nix-build-python3.9-ifcopenshell-211211.drv-0/source/src/svgfill/3rdparty/svgpp/include/svgpp/factory/angle.hpp:10:
In file included from /tmp/nix-build-python3.9-ifcopenshell-211211.drv-0/source/src/svgfill/3rdparty/svgpp/include/svgpp/factory/unitless_angle.hpp:10:
In file included from /tmp/nix-build-python3.9-ifcopenshell-211211.drv-0/source/src/svgfill/3rdparty/svgpp/include/svgpp/traits/angle_units.hpp:11:
In file included from include/boost/math/constants/constants.hpp:10:
In file included from include/boost/math/tools/config.hpp:21:
In file included from /nix/store/pzkz394gy6v1siyr69lgr030wqs9fxc9-libcxx-7.1.0-dev/include/c++/v1/cfloat:74:
[1m/nix/store/7l4sscn4qbc6jbc57m2nihjcz02ab32a-cgal-5.3/include/CGAL/float.h:21:10: [0m[0;1;31mfatal error: [0m[1m'CGAL/utils.h' file not found[0m
#include <CGAL/utils.h>
[0;1;32m         ^~~~~~~~~~~~~~
[0m[ 10%] [32mBuilding CXX object CMakeFiles/IfcParse.dir/tmp/nix-build-python3.9-ifcopenshell-211211.drv-0/source/src/ifcparse/Ifc4-schema.cpp.o[0m
5 errors generated.
make[2]: *** [svgfill/CMakeFiles/libsvgfill.dir/build.make:76: svgfill/CMakeFiles/libsvgfill.dir/src/svgfill.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:1075: svgfill/CMakeFiles/libsvgfill.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[ 11%] [32mBuilding CXX object CMakeFiles/IfcParse.dir/tmp/nix-build-python3.9-ifcopenshell-211211.drv-0/source/src/ifcparse/Ifc4x1.cpp.o[0m
/tmp/nix-build-python3.9-ifcopenshell-211211.drv-0/source/src/ifcwrap/IfcGeomWrapper.i:105: Warning 509: Overloaded method IfcGeom::tree::select_box(Bnd_Box const &) const effectively ignored,
/tmp/nix-build-python3.9-ifcopenshell-211211.drv-0/source/src/ifcwrap/IfcGeomWrapper.i:100: Warning 509: as it is shadowed by IfcGeom::tree::select_box(gp_Pnt const &) const.
[ 11%] [32mBuilding CXX object CMakeFiles/IfcParse.dir/tmp/nix-build-python3.9-ifcopenshell-211211.drv-0/source/src/ifcparse/Ifc4x1-schema.cpp.o[0m
[ 12%] [32mBuilding CXX object CMakeFiles/IfcParse.dir/tmp/nix-build-python3.9-ifcopenshell-211211.drv-0/source/src/ifcparse/Ifc4x2.cpp.o[0m
[ 13%] [32mBuilding CXX object CMakeFiles/IfcParse.dir/tmp/nix-build-python3.9-ifcopenshell-211211.drv-0/source/src/ifcparse/Ifc4x2-schema.cpp.o[0m
[ 13%] [32mBuilding CXX object CMakeFiles/IfcParse.dir/tmp/nix-build-python3.9-ifcopenshell-211211.drv-0/source/src/ifcparse/Ifc4x3_rc1.cpp.o[0m
/tmp/nix-build-python3.9-ifcopenshell-211211.drv-0/source/src/ifcwrap/../ifcparse/IfcFile.h:60: Warning 503: Can't wrap 'operator file_open_enum' unless renamed to a valid identifier.
/tmp/nix-build-python3.9-ifcopenshell-211211.drv-0/source/src/ifcwrap/../ifcparse/IfcFile.h:308: Warning 509: Overloaded method IfcParse::IfcFile::parsing_complete() effectively ignored,
/tmp/nix-build-python3.9-ifcopenshell-211211.drv-0/source/src/ifcwrap/../ifcparse/IfcFile.h:307: Warning 509: as it is shadowed by IfcParse::IfcFile::parsing_complete() const.
[ 14%] [32mBuilding CXX object CMakeFiles/IfcParse.dir/tmp/nix-build-python3.9-ifcopenshell-211211.drv-0/source/src/ifcparse/Ifc4x3_rc1-schema.cpp.o[0m
[ 14%] Built target ifcopenshell_wrapper_swig_compilation
[ 14%] [32mBuilding CXX object CMakeFiles/IfcParse.dir/tmp/nix-build-python3.9-ifcopenshell-211211.drv-0/source/src/ifcparse/Ifc4x3_rc2.cpp.o[0m
[ 15%] [32mBuilding CXX object CMakeFiles/IfcParse.dir/tmp/nix-build-python3.9-ifcopenshell-211211.drv-0/source/src/ifcparse/Ifc4x3_rc2-schema.cpp.o[0m
[ 15%] [32mBuilding CXX object CMakeFiles/IfcParse.dir/tmp/nix-build-python3.9-ifcopenshell-211211.drv-0/source/src/ifcparse/Ifc4x3_rc3.cpp.o[0m
[ 16%] [32mBuilding CXX object CMakeFiles/IfcParse.dir/tmp/nix-build-python3.9-ifcopenshell-211211.drv-0/source/src/ifcparse/Ifc4x3_rc3-schema.cpp.o[0m
[ 17%] [32mBuilding CXX object CMakeFiles/IfcParse.dir/tmp/nix-build-python3.9-ifcopenshell-211211.drv-0/source/src/ifcparse/Ifc4x3_rc4.cpp.o[0m
In file included from /tmp/nix-build-python3.9-ifcopenshell-211211.drv-0/source/src/ifcparse/IfcHierarchyHelper.cpp:30:
[1m/tmp/nix-build-python3.9-ifcopenshell-211211.drv-0/source/src/ifcparse/../ifcparse/IfcHierarchyHelper.h:247:29: [0m[0;1;35mwarning: [0m[1munused function 'get_children_of_relation' [-Wunused-function][0m
        aggregate_of_instance::ptr get_children_of_relation(IfcUtil::IfcBaseClass* t) {
[0;1;32m                                   ^
[0m[1m/tmp/nix-build-python3.9-ifcopenshell-211211.drv-0/source/src/ifcparse/../ifcparse/IfcHierarchyHelper.h:253:7: [0m[0;1;35mwarning: [0m[1munused function 'set_children_of_relation' [-Wunused-function][0m
        void set_children_of_relation(IfcUtil::IfcBaseClass* t, aggregate_of_instance::ptr& cs) {
[0;1;32m             ^
[0m2 warnings generated.
[ 17%] [32mBuilding CXX object CMakeFiles/IfcParse.dir/tmp/nix-build-python3.9-ifcopenshell-211211.drv-0/source/src/ifcparse/Ifc4x3_rc4-schema.cpp.o[0m
[ 18%] [32m[1mLinking CXX static library libIfcParse.a[0m
[ 18%] Built target IfcParse
make: *** [Makefile:156: all] Error 2
```
