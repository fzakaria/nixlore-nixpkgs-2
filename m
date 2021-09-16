From: "gpanders" <gpanders@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: buku fails to install on Darwin aarch64
Date: Thu, 16 Sep 2021 01:43:21 +0000
Message-ID: <138085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138085
X-GitHub-Login: gpanders
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

`buku` fails to install on aarch64 Darwin

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix-env -iA nixpkgs.buku`

### Expected behavior

buku is installed.

### Additional context

Log output:
```
installing 'buku-4.6'
these derivations will be built:
  /nix/store/6k4zx2v0j7l71knf2khvghabcrcziq0j-python3.9-Shapely-1.7.1.drv
  /nix/store/r72np9mi6ijg88m8kjbfrcg6mbfxsiqk-python3.9-GeoAlchemy2-0.9.3.drv
  /nix/store/x58ajlkhr6mm29c165mj66xcx9cr6182-python3.9-sqlalchemy-utils-0.36.6.drv
  /nix/store/xjqdwfqa1mqjvn793fnhhjd854imgyxh-python3.9-sqlalchemy-citext-1.8.0.drv
  /nix/store/qxil3x46jpy7mjllklcibbr9qnfs8762-python3.9-flask-admin-1.5.6.drv
  /nix/store/qkqigmkb3nazsjrylqll26l3jnimcpp5-buku-4.6.drv
building '/nix/store/6k4zx2v0j7l71knf2khvghabcrcziq0j-python3.9-Shapely-1.7.1.drv'...
Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing setuptools-build-hook
Using setuptoolsBuildPhase
Using setuptoolsShellHook
Sourcing pip-install-hook
Using pipInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing setuptools-check-hook
Using setuptoolsCheckPhase
Sourcing pytest-check-hook
Using pytestCheckPhase
Removing setuptoolsCheckPhase
unpacking sources
unpacking source archive /nix/store/4kzrb04nj5sddli7ws1wr0d8wvwa93rv-Shapely-1.7.1.tar.gz
source root is Shapely-1.7.1
setting SOURCE_DATE_EPOCH to timestamp 1597965599 of file Shapely-1.7.1/setup.cfg
patching sources
applying patch /nix/store/vj463xlprpph105rccss2kmc5dzv1yf9-77879a954d24d1596f986d16ba3eff5e13861164.patch
patching file tests/test_svg.py
patching file tests/test_wkb.py
applying patch /nix/store/5lqhir90j1njxxf20x6kylrq0qq6il2d-library-paths.patch
patching file shapely/geos.py
patching file tests/test_dlls.py
updateAutotoolsGnuConfigScriptsPhase
configuring
no configure script, doing nothing
building
Executing setuptoolsBuildPhase
running bdist_wheel
running build
running build_py
creating build
creating build/lib.macosx-10.6-arm64-3.9
creating build/lib.macosx-10.6-arm64-3.9/shapely
copying shapely/predicates.py -> build/lib.macosx-10.6-arm64-3.9/shapely
copying shapely/strtree.py -> build/lib.macosx-10.6-arm64-3.9/shapely
copying shapely/coords.py -> build/lib.macosx-10.6-arm64-3.9/shapely
copying shapely/linref.py -> build/lib.macosx-10.6-arm64-3.9/shapely
copying shapely/prepared.py -> build/lib.macosx-10.6-arm64-3.9/shapely
copying shapely/affinity.py -> build/lib.macosx-10.6-arm64-3.9/shapely
copying shapely/__init__.py -> build/lib.macosx-10.6-arm64-3.9/shapely
copying shapely/ctypes_declarations.py -> build/lib.macosx-10.6-arm64-3.9/shapely
copying shapely/ops.py -> build/lib.macosx-10.6-arm64-3.9/shapely
copying shapely/geos.py -> build/lib.macosx-10.6-arm64-3.9/shapely
copying shapely/iterops.py -> build/lib.macosx-10.6-arm64-3.9/shapely
copying shapely/wkt.py -> build/lib.macosx-10.6-arm64-3.9/shapely
copying shapely/topology.py -> build/lib.macosx-10.6-arm64-3.9/shapely
copying shapely/impl.py -> build/lib.macosx-10.6-arm64-3.9/shapely
copying shapely/errors.py -> build/lib.macosx-10.6-arm64-3.9/shapely
copying shapely/wkb.py -> build/lib.macosx-10.6-arm64-3.9/shapely
copying shapely/_buildcfg.py -> build/lib.macosx-10.6-arm64-3.9/shapely
copying shapely/validation.py -> build/lib.macosx-10.6-arm64-3.9/shapely
creating build/lib.macosx-10.6-arm64-3.9/shapely/geometry
copying shapely/geometry/geo.py -> build/lib.macosx-10.6-arm64-3.9/shapely/geometry
copying shapely/geometry/multilinestring.py -> build/lib.macosx-10.6-arm64-3.9/shapely/geometry
copying shapely/geometry/proxy.py -> build/lib.macosx-10.6-arm64-3.9/shapely/geometry
copying shapely/geometry/multipolygon.py -> build/lib.macosx-10.6-arm64-3.9/shapely/geometry
copying shapely/geometry/polygon.py -> build/lib.macosx-10.6-arm64-3.9/shapely/geometry
copying shapely/geometry/linestring.py -> build/lib.macosx-10.6-arm64-3.9/shapely/geometry
copying shapely/geometry/multipoint.py -> build/lib.macosx-10.6-arm64-3.9/shapely/geometry
copying shapely/geometry/__init__.py -> build/lib.macosx-10.6-arm64-3.9/shapely/geometry
copying shapely/geometry/point.py -> build/lib.macosx-10.6-arm64-3.9/shapely/geometry
copying shapely/geometry/collection.py -> build/lib.macosx-10.6-arm64-3.9/shapely/geometry
copying shapely/geometry/base.py -> build/lib.macosx-10.6-arm64-3.9/shapely/geometry
creating build/lib.macosx-10.6-arm64-3.9/shapely/algorithms
copying shapely/algorithms/__init__.py -> build/lib.macosx-10.6-arm64-3.9/shapely/algorithms
copying shapely/algorithms/polylabel.py -> build/lib.macosx-10.6-arm64-3.9/shapely/algorithms
copying shapely/algorithms/cga.py -> build/lib.macosx-10.6-arm64-3.9/shapely/algorithms
creating build/lib.macosx-10.6-arm64-3.9/shapely/examples
copying shapely/examples/geoms.py -> build/lib.macosx-10.6-arm64-3.9/shapely/examples
copying shapely/examples/__init__.py -> build/lib.macosx-10.6-arm64-3.9/shapely/examples
copying shapely/examples/intersect.py -> build/lib.macosx-10.6-arm64-3.9/shapely/examples
copying shapely/examples/dissolve.py -> build/lib.macosx-10.6-arm64-3.9/shapely/examples
creating build/lib.macosx-10.6-arm64-3.9/shapely/speedups
copying shapely/speedups/__init__.py -> build/lib.macosx-10.6-arm64-3.9/shapely/speedups
creating build/lib.macosx-10.6-arm64-3.9/shapely/vectorized
copying shapely/vectorized/__init__.py -> build/lib.macosx-10.6-arm64-3.9/shapely/vectorized
running egg_info
writing Shapely.egg-info/PKG-INFO
writing dependency_links to Shapely.egg-info/dependency_links.txt
writing requirements to Shapely.egg-info/requires.txt
writing top-level names to Shapely.egg-info/top_level.txt
reading manifest file 'Shapely.egg-info/SOURCES.txt'
adding license file 'LICENSE.txt'
writing manifest file 'Shapely.egg-info/SOURCES.txt'
copying shapely/_geos.pxi -> build/lib.macosx-10.6-arm64-3.9/shapely
copying shapely/speedups/_speedups.c -> build/lib.macosx-10.6-arm64-3.9/shapely/speedups
copying shapely/speedups/_speedups.pyx -> build/lib.macosx-10.6-arm64-3.9/shapely/speedups
copying shapely/vectorized/_vectorized.c -> build/lib.macosx-10.6-arm64-3.9/shapely/vectorized
copying shapely/vectorized/_vectorized.pyx -> build/lib.macosx-10.6-arm64-3.9/shapely/vectorized
running build_ext
skipping 'shapely/vectorized/_vectorized.c' Cython extension (up-to-date)
building 'shapely.speedups._speedups' extension
creating build/temp.macosx-10.6-arm64-3.9
creating build/temp.macosx-10.6-arm64-3.9/shapely
creating build/temp.macosx-10.6-arm64-3.9/shapely/speedups
clang -fno-strict-aliasing -Wsign-compare -Wunreachable-code -DNDEBUG -g -fwrapv -O3 -Wall -I/nix/store/k1v9mnka00n414fpc5340358s08l7k93-geos-3.9.1/include -I/nix/store/myjyl9jfhkzsqfbaxfsqmm8q86zjrgvv-python3.9-numpy-1.20.3/lib/python3.9/site-packages/numpy/core/include -I/nix/store/blzb8lql4vjjj6v30ayg43dlk68316vk-python3-3.9.6/include/python3.9 -c shapely/speedups/_speedups.c -o build/temp.macosx-10.6-arm64-3.9/shapely/speedups/_speedups.o
clang-11: warning: argument unused during compilation: '-fno-strict-overflow' [-Wunused-command-line-argument]
shapely/speedups/_speedups.c:5240:39: warning: comparison of integers of different signs: 'int' and 'unsigned int' [-Wsign-compare]
      for (__pyx_t_12 = 0; __pyx_t_12 < __pyx_t_14; __pyx_t_12+=1) {
                           ~~~~~~~~~~ ^ ~~~~~~~~~~
shapely/speedups/_speedups.c:5352:31: warning: comparison of integers of different signs: 'int' and 'unsigned int' [-Wsign-compare]
      __pyx_t_5 = ((__pyx_v_M > __pyx_v_m) != 0);
                    ~~~~~~~~~ ^ ~~~~~~~~~
shapely/speedups/_speedups.c:5940:39: warning: comparison of integers of different signs: 'int' and 'unsigned int' [-Wsign-compare]
      for (__pyx_t_12 = 0; __pyx_t_12 < __pyx_t_14; __pyx_t_12+=1) {
                           ~~~~~~~~~~ ^ ~~~~~~~~~~
shapely/speedups/_speedups.c:6159:31: warning: comparison of integers of different signs: 'int' and 'unsigned int' [-Wsign-compare]
      __pyx_t_4 = ((__pyx_v_M > __pyx_v_m) != 0);
                    ~~~~~~~~~ ^ ~~~~~~~~~
shapely/speedups/_speedups.c:1729:28: warning: unused function '__pyx_f_7shapely_8speedups_9_speedups_get_geos_context_handle' [-Wunused-function]
static GEOSContextHandle_t __pyx_f_7shapely_8speedups_9_speedups_get_geos_context_handle(void) {
                           ^
shapely/speedups/_speedups.c:1815:30: warning: unused function '__pyx_f_7shapely_8speedups_9_speedups_geos_from_prepared' [-Wunused-function]
static GEOSPreparedGeometry *__pyx_f_7shapely_8speedups_9_speedups_geos_from_prepared(PyObject *__pyx_v_shapely_geom) {
                             ^
6 warnings generated.
warning: no library file corresponding to '/nix/store/myjyl9jfhkzsqfbaxfsqmm8q86zjrgvv-python3.9-numpy-1.20.3/lib/python3.9/site-packages/numpy/core/include' found (skipping)
clang -bundle -undefined dynamic_lookup -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.2.11/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.6.0.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.4.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.2.5/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-3.4.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.20/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.35.5/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-6.3p08/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-1.1.1l/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-apple-framework-SystemConfiguration-11.0.0/lib -L/nix/store/rxsjqiyd6m2mjv568gh9qwp0bxvq1bgg-tzdata-2021a/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.2.11/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.6.0.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.4.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.2.5/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-3.4.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.20/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.35.5/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-6.3p08/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-1.1.1l/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-apple-framework-SystemConfiguration-11.0.0/lib -L/nix/store/rxsjqiyd6m2mjv568gh9qwp0bxvq1bgg-tzdata-2021a/lib build/temp.macosx-10.6-arm64-3.9/shapely/speedups/_speedups.o -L/nix/store/k1v9mnka00n414fpc5340358s08l7k93-geos-3.9.1/lib -L/nix/store/blzb8lql4vjjj6v30ayg43dlk68316vk-python3-3.9.6/lib -lgeos_c -o build/lib.macosx-10.6-arm64-3.9/shapely/speedups/_speedups.cpython-39-darwin.so
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.2.11/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.6.0.2/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.4.1/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.2.5/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-3.4.2/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.20/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.35.5/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-6.3p08/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.2/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-1.1.1l/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-apple-framework-SystemConfiguration-11.0.0/lib'
ld: warning: directory not found for option '-L/nix/store/rxsjqiyd6m2mjv568gh9qwp0bxvq1bgg-tzdata-2021a/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.2.11/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.6.0.2/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.4.1/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.2.5/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-3.4.2/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.20/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.35.5/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-6.3p08/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.2/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-1.1.1l/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-apple-framework-SystemConfiguration-11.0.0/lib'
ld: warning: directory not found for option '-L/nix/store/rxsjqiyd6m2mjv568gh9qwp0bxvq1bgg-tzdata-2021a/lib'
building 'shapely.vectorized._vectorized' extension
creating build/temp.macosx-10.6-arm64-3.9/shapely/vectorized
clang -fno-strict-aliasing -Wsign-compare -Wunreachable-code -DNDEBUG -g -fwrapv -O3 -Wall -I/nix/store/k1v9mnka00n414fpc5340358s08l7k93-geos-3.9.1/include -I/nix/store/myjyl9jfhkzsqfbaxfsqmm8q86zjrgvv-python3.9-numpy-1.20.3/lib/python3.9/site-packages/numpy/core/include -I/nix/store/blzb8lql4vjjj6v30ayg43dlk68316vk-python3-3.9.6/include/python3.9 -c shapely/vectorized/_vectorized.c -o build/temp.macosx-10.6-arm64-3.9/shapely/vectorized/_vectorized.o
clang-11: warning: argument unused during compilation: '-fno-strict-overflow' [-Wunused-command-line-argument]
In file included from shapely/vectorized/_vectorized.c:610:
In file included from /nix/store/myjyl9jfhkzsqfbaxfsqmm8q86zjrgvv-python3.9-numpy-1.20.3/lib/python3.9/site-packages/numpy/core/include/numpy/arrayobject.h:4:
In file included from /nix/store/myjyl9jfhkzsqfbaxfsqmm8q86zjrgvv-python3.9-numpy-1.20.3/lib/python3.9/site-packages/numpy/core/include/numpy/ndarrayobject.h:12:
In file included from /nix/store/myjyl9jfhkzsqfbaxfsqmm8q86zjrgvv-python3.9-numpy-1.20.3/lib/python3.9/site-packages/numpy/core/include/numpy/ndarraytypes.h:1944:
/nix/store/myjyl9jfhkzsqfbaxfsqmm8q86zjrgvv-python3.9-numpy-1.20.3/lib/python3.9/site-packages/numpy/core/include/numpy/npy_1_7_deprecated_api.h:17:2: warning: "Using deprecated NumPy API, disable it with "          "#define NPY_NO_DEPRECATED_API NPY_1_7_API_VERSION" [-W#warnings]
#warning "Using deprecated NumPy API, disable it with " \
 ^
1 warning generated.
warning: no library file corresponding to '/nix/store/myjyl9jfhkzsqfbaxfsqmm8q86zjrgvv-python3.9-numpy-1.20.3/lib/python3.9/site-packages/numpy/core/include' found (skipping)
clang -bundle -undefined dynamic_lookup -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.2.11/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.6.0.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.4.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.2.5/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-3.4.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.20/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.35.5/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-6.3p08/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-1.1.1l/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-apple-framework-SystemConfiguration-11.0.0/lib -L/nix/store/rxsjqiyd6m2mjv568gh9qwp0bxvq1bgg-tzdata-2021a/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.2.11/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.6.0.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.4.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.2.5/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-3.4.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.20/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.35.5/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-6.3p08/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-1.1.1l/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-apple-framework-SystemConfiguration-11.0.0/lib -L/nix/store/rxsjqiyd6m2mjv568gh9qwp0bxvq1bgg-tzdata-2021a/lib build/temp.macosx-10.6-arm64-3.9/shapely/vectorized/_vectorized.o -L/nix/store/k1v9mnka00n414fpc5340358s08l7k93-geos-3.9.1/lib -L/nix/store/blzb8lql4vjjj6v30ayg43dlk68316vk-python3-3.9.6/lib -lgeos_c -o build/lib.macosx-10.6-arm64-3.9/shapely/vectorized/_vectorized.cpython-39-darwin.so
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.2.11/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.6.0.2/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.4.1/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.2.5/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-3.4.2/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.20/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.35.5/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-6.3p08/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.2/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-1.1.1l/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-apple-framework-SystemConfiguration-11.0.0/lib'
ld: warning: directory not found for option '-L/nix/store/rxsjqiyd6m2mjv568gh9qwp0bxvq1bgg-tzdata-2021a/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.2.11/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.6.0.2/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.4.1/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.2.5/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-3.4.2/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.20/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.35.5/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-6.3p08/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.2/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-1.1.1l/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-apple-framework-SystemConfiguration-11.0.0/lib'
ld: warning: directory not found for option '-L/nix/store/rxsjqiyd6m2mjv568gh9qwp0bxvq1bgg-tzdata-2021a/lib'
installing to build/bdist.macosx-10.6-arm64/wheel
running install
running install_lib
creating build/bdist.macosx-10.6-arm64
creating build/bdist.macosx-10.6-arm64/wheel
creating build/bdist.macosx-10.6-arm64/wheel/shapely
copying build/lib.macosx-10.6-arm64-3.9/shapely/predicates.py -> build/bdist.macosx-10.6-arm64/wheel/shapely
creating build/bdist.macosx-10.6-arm64/wheel/shapely/speedups
copying build/lib.macosx-10.6-arm64-3.9/shapely/speedups/_speedups.cpython-39-darwin.so -> build/bdist.macosx-10.6-arm64/wheel/shapely/speedups
copying build/lib.macosx-10.6-arm64-3.9/shapely/speedups/_speedups.pyx -> build/bdist.macosx-10.6-arm64/wheel/shapely/speedups
copying build/lib.macosx-10.6-arm64-3.9/shapely/speedups/_speedups.c -> build/bdist.macosx-10.6-arm64/wheel/shapely/speedups
copying build/lib.macosx-10.6-arm64-3.9/shapely/speedups/__init__.py -> build/bdist.macosx-10.6-arm64/wheel/shapely/speedups
copying build/lib.macosx-10.6-arm64-3.9/shapely/strtree.py -> build/bdist.macosx-10.6-arm64/wheel/shapely
copying build/lib.macosx-10.6-arm64-3.9/shapely/coords.py -> build/bdist.macosx-10.6-arm64/wheel/shapely
copying build/lib.macosx-10.6-arm64-3.9/shapely/linref.py -> build/bdist.macosx-10.6-arm64/wheel/shapely
copying build/lib.macosx-10.6-arm64-3.9/shapely/prepared.py -> build/bdist.macosx-10.6-arm64/wheel/shapely
creating build/bdist.macosx-10.6-arm64/wheel/shapely/algorithms
copying build/lib.macosx-10.6-arm64-3.9/shapely/algorithms/__init__.py -> build/bdist.macosx-10.6-arm64/wheel/shapely/algorithms
copying build/lib.macosx-10.6-arm64-3.9/shapely/algorithms/polylabel.py -> build/bdist.macosx-10.6-arm64/wheel/shapely/algorithms
copying build/lib.macosx-10.6-arm64-3.9/shapely/algorithms/cga.py -> build/bdist.macosx-10.6-arm64/wheel/shapely/algorithms
copying build/lib.macosx-10.6-arm64-3.9/shapely/affinity.py -> build/bdist.macosx-10.6-arm64/wheel/shapely
copying build/lib.macosx-10.6-arm64-3.9/shapely/__init__.py -> build/bdist.macosx-10.6-arm64/wheel/shapely
copying build/lib.macosx-10.6-arm64-3.9/shapely/ctypes_declarations.py -> build/bdist.macosx-10.6-arm64/wheel/shapely
copying build/lib.macosx-10.6-arm64-3.9/shapely/ops.py -> build/bdist.macosx-10.6-arm64/wheel/shapely
copying build/lib.macosx-10.6-arm64-3.9/shapely/geos.py -> build/bdist.macosx-10.6-arm64/wheel/shapely
copying build/lib.macosx-10.6-arm64-3.9/shapely/iterops.py -> build/bdist.macosx-10.6-arm64/wheel/shapely
creating build/bdist.macosx-10.6-arm64/wheel/shapely/examples
copying build/lib.macosx-10.6-arm64-3.9/shapely/examples/geoms.py -> build/bdist.macosx-10.6-arm64/wheel/shapely/examples
copying build/lib.macosx-10.6-arm64-3.9/shapely/examples/__init__.py -> build/bdist.macosx-10.6-arm64/wheel/shapely/examples
copying build/lib.macosx-10.6-arm64-3.9/shapely/examples/intersect.py -> build/bdist.macosx-10.6-arm64/wheel/shapely/examples
copying build/lib.macosx-10.6-arm64-3.9/shapely/examples/dissolve.py -> build/bdist.macosx-10.6-arm64/wheel/shapely/examples
copying build/lib.macosx-10.6-arm64-3.9/shapely/wkt.py -> build/bdist.macosx-10.6-arm64/wheel/shapely
copying build/lib.macosx-10.6-arm64-3.9/shapely/topology.py -> build/bdist.macosx-10.6-arm64/wheel/shapely
creating build/bdist.macosx-10.6-arm64/wheel/shapely/vectorized
copying build/lib.macosx-10.6-arm64-3.9/shapely/vectorized/__init__.py -> build/bdist.macosx-10.6-arm64/wheel/shapely/vectorized
copying build/lib.macosx-10.6-arm64-3.9/shapely/vectorized/_vectorized.cpython-39-darwin.so -> build/bdist.macosx-10.6-arm64/wheel/shapely/vectorized
copying build/lib.macosx-10.6-arm64-3.9/shapely/vectorized/_vectorized.c -> build/bdist.macosx-10.6-arm64/wheel/shapely/vectorized
copying build/lib.macosx-10.6-arm64-3.9/shapely/vectorized/_vectorized.pyx -> build/bdist.macosx-10.6-arm64/wheel/shapely/vectorized
copying build/lib.macosx-10.6-arm64-3.9/shapely/impl.py -> build/bdist.macosx-10.6-arm64/wheel/shapely
copying build/lib.macosx-10.6-arm64-3.9/shapely/errors.py -> build/bdist.macosx-10.6-arm64/wheel/shapely
creating build/bdist.macosx-10.6-arm64/wheel/shapely/geometry
copying build/lib.macosx-10.6-arm64-3.9/shapely/geometry/geo.py -> build/bdist.macosx-10.6-arm64/wheel/shapely/geometry
copying build/lib.macosx-10.6-arm64-3.9/shapely/geometry/multilinestring.py -> build/bdist.macosx-10.6-arm64/wheel/shapely/geometry
copying build/lib.macosx-10.6-arm64-3.9/shapely/geometry/proxy.py -> build/bdist.macosx-10.6-arm64/wheel/shapely/geometry
copying build/lib.macosx-10.6-arm64-3.9/shapely/geometry/multipolygon.py -> build/bdist.macosx-10.6-arm64/wheel/shapely/geometry
copying build/lib.macosx-10.6-arm64-3.9/shapely/geometry/polygon.py -> build/bdist.macosx-10.6-arm64/wheel/shapely/geometry
copying build/lib.macosx-10.6-arm64-3.9/shapely/geometry/linestring.py -> build/bdist.macosx-10.6-arm64/wheel/shapely/geometry
copying build/lib.macosx-10.6-arm64-3.9/shapely/geometry/multipoint.py -> build/bdist.macosx-10.6-arm64/wheel/shapely/geometry
copying build/lib.macosx-10.6-arm64-3.9/shapely/geometry/__init__.py -> build/bdist.macosx-10.6-arm64/wheel/shapely/geometry
copying build/lib.macosx-10.6-arm64-3.9/shapely/geometry/point.py -> build/bdist.macosx-10.6-arm64/wheel/shapely/geometry
copying build/lib.macosx-10.6-arm64-3.9/shapely/geometry/collection.py -> build/bdist.macosx-10.6-arm64/wheel/shapely/geometry
copying build/lib.macosx-10.6-arm64-3.9/shapely/geometry/base.py -> build/bdist.macosx-10.6-arm64/wheel/shapely/geometry
copying build/lib.macosx-10.6-arm64-3.9/shapely/wkb.py -> build/bdist.macosx-10.6-arm64/wheel/shapely
copying build/lib.macosx-10.6-arm64-3.9/shapely/_buildcfg.py -> build/bdist.macosx-10.6-arm64/wheel/shapely
copying build/lib.macosx-10.6-arm64-3.9/shapely/_geos.pxi -> build/bdist.macosx-10.6-arm64/wheel/shapely
copying build/lib.macosx-10.6-arm64-3.9/shapely/validation.py -> build/bdist.macosx-10.6-arm64/wheel/shapely
running install_egg_info
Copying Shapely.egg-info to build/bdist.macosx-10.6-arm64/wheel/Shapely-1.7.1-py3.9.egg-info
running install_scripts
adding license file "LICENSE.txt" (matched pattern "LICEN[CS]E*")
creating build/bdist.macosx-10.6-arm64/wheel/Shapely-1.7.1.dist-info/WHEEL
creating 'dist/Shapely-1.7.1-cp39-cp39-macosx_11_0_arm64.whl' and adding 'build/bdist.macosx-10.6-arm64/wheel' to it
adding 'shapely/__init__.py'
adding 'shapely/_buildcfg.py'
adding 'shapely/_geos.pxi'
adding 'shapely/affinity.py'
adding 'shapely/coords.py'
adding 'shapely/ctypes_declarations.py'
adding 'shapely/errors.py'
adding 'shapely/geos.py'
adding 'shapely/impl.py'
adding 'shapely/iterops.py'
adding 'shapely/linref.py'
adding 'shapely/ops.py'
adding 'shapely/predicates.py'
adding 'shapely/prepared.py'
adding 'shapely/strtree.py'
adding 'shapely/topology.py'
adding 'shapely/validation.py'
adding 'shapely/wkb.py'
adding 'shapely/wkt.py'
adding 'shapely/algorithms/__init__.py'
adding 'shapely/algorithms/cga.py'
adding 'shapely/algorithms/polylabel.py'
adding 'shapely/examples/__init__.py'
adding 'shapely/examples/dissolve.py'
adding 'shapely/examples/geoms.py'
adding 'shapely/examples/intersect.py'
adding 'shapely/geometry/__init__.py'
adding 'shapely/geometry/base.py'
adding 'shapely/geometry/collection.py'
adding 'shapely/geometry/geo.py'
adding 'shapely/geometry/linestring.py'
adding 'shapely/geometry/multilinestring.py'
adding 'shapely/geometry/multipoint.py'
adding 'shapely/geometry/multipolygon.py'
adding 'shapely/geometry/point.py'
adding 'shapely/geometry/polygon.py'
adding 'shapely/geometry/proxy.py'
adding 'shapely/speedups/__init__.py'
adding 'shapely/speedups/_speedups.c'
adding 'shapely/speedups/_speedups.cpython-39-darwin.so'
adding 'shapely/speedups/_speedups.pyx'
adding 'shapely/vectorized/__init__.py'
adding 'shapely/vectorized/_vectorized.c'
adding 'shapely/vectorized/_vectorized.cpython-39-darwin.so'
adding 'shapely/vectorized/_vectorized.pyx'
adding 'Shapely-1.7.1.dist-info/LICENSE.txt'
adding 'Shapely-1.7.1.dist-info/METADATA'
adding 'Shapely-1.7.1.dist-info/WHEEL'
adding 'Shapely-1.7.1.dist-info/top_level.txt'
adding 'Shapely-1.7.1.dist-info/RECORD'
removing build/bdist.macosx-10.6-arm64/wheel
Finished executing setuptoolsBuildPhase
installing
Executing pipInstallPhase
/private/tmp/nix-build-python3.9-Shapely-1.7.1.drv-0/Shapely-1.7.1/dist /private/tmp/nix-build-python3.9-Shapely-1.7.1.drv-0/Shapely-1.7.1
Processing ./Shapely-1.7.1-cp39-cp39-macosx_11_0_arm64.whl
Installing collected packages: Shapely
Successfully installed Shapely-1.7.1
/private/tmp/nix-build-python3.9-Shapely-1.7.1.drv-0/Shapely-1.7.1
Finished executing pipInstallPhase
post-installation fixup
strip is /nix/store/06w4kn8ib9y9fmbh4jbqck3zdzr26813-clang-wrapper-11.1.0/bin/strip
stripping (with command strip and flags -S) in /nix/store/m38dhjrqvkx8sg3yw197gvkwbgadzvfc-python3.9-Shapely-1.7.1/lib 
patching script interpreter paths in /nix/store/m38dhjrqvkx8sg3yw197gvkwbgadzvfc-python3.9-Shapely-1.7.1
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
running install tests
no Makefile or custom installCheckPhase, doing nothing
pythonCatchConflictsPhase
pythonRemoveBinBytecodePhase
pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: shapely
pytestCheckPhase
Executing pytestCheckPhase
============================= test session starts ==============================
platform darwin -- Python 3.9.6, pytest-6.2.4, py-1.10.0, pluggy-0.13.1
numpy: 1.20.3
rootdir: /private/tmp/nix-build-python3.9-Shapely-1.7.1.drv-0/Shapely-1.7.1, configfile: setup.cfg, testpaths: tests
collected 361 items / 8 deselected / 353 selected                              

tests/test_affinity.py ...............                                   [  4%]
tests/test_box.py ....                                                   [  5%]
tests/test_buffer.py .........                                           [  7%]
tests/test_cga.py .....                                                  [  9%]
tests/test_clip_by_rect.py .......xx                                     [ 11%]
tests/test_coords.py ...                                                 [ 12%]
tests/test_create_inconsistent_dimensionality.py .......                 [ 14%]
tests/test_default_impl.py ..                                            [ 15%]
tests/test_delaunay.py ....                                              [ 16%]
tests/test_delegated.py ...                                              [ 17%]
tests/test_dlls.py ...                                                   [ 18%]
tests/test_doctests.py .                                                 [ 18%]
tests/test_emptiness.py ..............                                   [ 22%]
tests/test_empty_polygons.py ....                                        [ 23%]
tests/test_equality.py ....                                              [ 24%]
tests/test_geointerface.py ....                                          [ 25%]
tests/test_geometry_base.py ....                                         [ 26%]
tests/test_geomseq.py ..                                                 [ 27%]
tests/test_geos_err_handler.py FF..F.                                    [ 29%]
tests/test_getitem.py ............                                       [ 32%]
tests/test_hash.py ...                                                   [ 33%]
tests/test_invalid_geometries.py ..                                      [ 33%]
tests/test_iterops.py ....                                               [ 35%]
tests/test_linear_referencing.py ..........                              [ 37%]
tests/test_linemerge.py ..                                               [ 38%]
tests/test_linestring.py ........                                        [ 40%]
tests/test_locale.py ..                                                  [ 41%]
tests/test_mapping.py ...                                                [ 42%]
tests/test_minimum_clearance.py Fatal Python error: Bus error

Current thread 0x00000001002bbd40 (most recent call first):
  File "/nix/store/m38dhjrqvkx8sg3yw197gvkwbgadzvfc-python3.9-Shapely-1.7.1/lib/python3.9/site-packages/shapely/topology.py", line 57 in __call__
  File "/nix/store/m38dhjrqvkx8sg3yw197gvkwbgadzvfc-python3.9-Shapely-1.7.1/lib/python3.9/site-packages/shapely/geometry/base.py", line 458 in minimum_clearance
  File "/private/tmp/nix-build-python3.9-Shapely-1.7.1.drv-0/Shapely-1.7.1/tests/test_minimum_clearance.py", line 18 in test_point
  File "/nix/store/iabxd1mwkgqv8kdq175dgx5bv7wjr9p3-python3.9-pytest-6.2.4/lib/python3.9/site-packages/_pytest/python.py", line 183 in pytest_pyfunc_call
  File "/nix/store/fbspwraskkqa3lfif4lh1z3l97i5g0aa-python3.9-pluggy-0.13.1/lib/python3.9/site-packages/pluggy/callers.py", line 187 in _multicall
  File "/nix/store/fbspwraskkqa3lfif4lh1z3l97i5g0aa-python3.9-pluggy-0.13.1/lib/python3.9/site-packages/pluggy/manager.py", line 84 in <lambda>
  File "/nix/store/fbspwraskkqa3lfif4lh1z3l97i5g0aa-python3.9-pluggy-0.13.1/lib/python3.9/site-packages/pluggy/manager.py", line 93 in _hookexec
  File "/nix/store/fbspwraskkqa3lfif4lh1z3l97i5g0aa-python3.9-pluggy-0.13.1/lib/python3.9/site-packages/pluggy/hooks.py", line 286 in __call__
  File "/nix/store/iabxd1mwkgqv8kdq175dgx5bv7wjr9p3-python3.9-pytest-6.2.4/lib/python3.9/site-packages/_pytest/python.py", line 1641 in runtest
  File "/nix/store/iabxd1mwkgqv8kdq175dgx5bv7wjr9p3-python3.9-pytest-6.2.4/lib/python3.9/site-packages/_pytest/runner.py", line 162 in pytest_runtest_call
  File "/nix/store/fbspwraskkqa3lfif4lh1z3l97i5g0aa-python3.9-pluggy-0.13.1/lib/python3.9/site-packages/pluggy/callers.py", line 187 in _multicall
  File "/nix/store/fbspwraskkqa3lfif4lh1z3l97i5g0aa-python3.9-pluggy-0.13.1/lib/python3.9/site-packages/pluggy/manager.py", line 84 in <lambda>
  File "/nix/store/fbspwraskkqa3lfif4lh1z3l97i5g0aa-python3.9-pluggy-0.13.1/lib/python3.9/site-packages/pluggy/manager.py", line 93 in _hookexec
  File "/nix/store/fbspwraskkqa3lfif4lh1z3l97i5g0aa-python3.9-pluggy-0.13.1/lib/python3.9/site-packages/pluggy/hooks.py", line 286 in __call__
  File "/nix/store/iabxd1mwkgqv8kdq175dgx5bv7wjr9p3-python3.9-pytest-6.2.4/lib/python3.9/site-packages/_pytest/runner.py", line 255 in <lambda>
  File "/nix/store/iabxd1mwkgqv8kdq175dgx5bv7wjr9p3-python3.9-pytest-6.2.4/lib/python3.9/site-packages/_pytest/runner.py", line 311 in from_call
  File "/nix/store/iabxd1mwkgqv8kdq175dgx5bv7wjr9p3-python3.9-pytest-6.2.4/lib/python3.9/site-packages/_pytest/runner.py", line 254 in call_runtest_hook
  File "/nix/store/iabxd1mwkgqv8kdq175dgx5bv7wjr9p3-python3.9-pytest-6.2.4/lib/python3.9/site-packages/_pytest/runner.py", line 215 in call_and_report
  File "/nix/store/iabxd1mwkgqv8kdq175dgx5bv7wjr9p3-python3.9-pytest-6.2.4/lib/python3.9/site-packages/_pytest/runner.py", line 126 in runtestprotocol
  File "/nix/store/iabxd1mwkgqv8kdq175dgx5bv7wjr9p3-python3.9-pytest-6.2.4/lib/python3.9/site-packages/_pytest/runner.py", line 109 in pytest_runtest_protocol
  File "/nix/store/fbspwraskkqa3lfif4lh1z3l97i5g0aa-python3.9-pluggy-0.13.1/lib/python3.9/site-packages/pluggy/callers.py", line 187 in _multicall
  File "/nix/store/fbspwraskkqa3lfif4lh1z3l97i5g0aa-python3.9-pluggy-0.13.1/lib/python3.9/site-packages/pluggy/manager.py", line 84 in <lambda>
  File "/nix/store/fbspwraskkqa3lfif4lh1z3l97i5g0aa-python3.9-pluggy-0.13.1/lib/python3.9/site-packages/pluggy/manager.py", line 93 in _hookexec
  File "/nix/store/fbspwraskkqa3lfif4lh1z3l97i5g0aa-python3.9-pluggy-0.13.1/lib/python3.9/site-packages/pluggy/hooks.py", line 286 in __call__
  File "/nix/store/iabxd1mwkgqv8kdq175dgx5bv7wjr9p3-python3.9-pytest-6.2.4/lib/python3.9/site-packages/_pytest/main.py", line 348 in pytest_runtestloop
  File "/nix/store/fbspwraskkqa3lfif4lh1z3l97i5g0aa-python3.9-pluggy-0.13.1/lib/python3.9/site-packages/pluggy/callers.py", line 187 in _multicall
  File "/nix/store/fbspwraskkqa3lfif4lh1z3l97i5g0aa-python3.9-pluggy-0.13.1/lib/python3.9/site-packages/pluggy/manager.py", line 84 in <lambda>
  File "/nix/store/fbspwraskkqa3lfif4lh1z3l97i5g0aa-python3.9-pluggy-0.13.1/lib/python3.9/site-packages/pluggy/manager.py", line 93 in _hookexec
  File "/nix/store/fbspwraskkqa3lfif4lh1z3l97i5g0aa-python3.9-pluggy-0.13.1/lib/python3.9/site-packages/pluggy/hooks.py", line 286 in __call__
  File "/nix/store/iabxd1mwkgqv8kdq175dgx5bv7wjr9p3-python3.9-pytest-6.2.4/lib/python3.9/site-packages/_pytest/main.py", line 323 in _main
  File "/nix/store/iabxd1mwkgqv8kdq175dgx5bv7wjr9p3-python3.9-pytest-6.2.4/lib/python3.9/site-packages/_pytest/main.py", line 269 in wrap_session
  File "/nix/store/iabxd1mwkgqv8kdq175dgx5bv7wjr9p3-python3.9-pytest-6.2.4/lib/python3.9/site-packages/_pytest/main.py", line 316 in pytest_cmdline_main
  File "/nix/store/fbspwraskkqa3lfif4lh1z3l97i5g0aa-python3.9-pluggy-0.13.1/lib/python3.9/site-packages/pluggy/callers.py", line 187 in _multicall
  File "/nix/store/fbspwraskkqa3lfif4lh1z3l97i5g0aa-python3.9-pluggy-0.13.1/lib/python3.9/site-packages/pluggy/manager.py", line 84 in <lambda>
  File "/nix/store/fbspwraskkqa3lfif4lh1z3l97i5g0aa-python3.9-pluggy-0.13.1/lib/python3.9/site-packages/pluggy/manager.py", line 93 in _hookexec
  File "/nix/store/fbspwraskkqa3lfif4lh1z3l97i5g0aa-python3.9-pluggy-0.13.1/lib/python3.9/site-packages/pluggy/hooks.py", line 286 in __call__
  File "/nix/store/iabxd1mwkgqv8kdq175dgx5bv7wjr9p3-python3.9-pytest-6.2.4/lib/python3.9/site-packages/_pytest/config/__init__.py", line 162 in main
  File "/nix/store/iabxd1mwkgqv8kdq175dgx5bv7wjr9p3-python3.9-pytest-6.2.4/lib/python3.9/site-packages/_pytest/config/__init__.py", line 185 in console_main
  File "/nix/store/iabxd1mwkgqv8kdq175dgx5bv7wjr9p3-python3.9-pytest-6.2.4/lib/python3.9/site-packages/pytest/__main__.py", line 5 in <module>
  File "/nix/store/blzb8lql4vjjj6v30ayg43dlk68316vk-python3-3.9.6/lib/python3.9/runpy.py", line 87 in _run_code
  File "/nix/store/blzb8lql4vjjj6v30ayg43dlk68316vk-python3-3.9.6/lib/python3.9/runpy.py", line 197 in _run_module_as_main
/nix/store/l6k2g7g77ac58xz1s95hdw2wf346v6hh-pytest-check-hook/nix-support/setup-hook: line 53: 64924 Bus error: 10           /nix/store/blzb8lql4vjjj6v30ayg43dlk68316vk-python3-3.9.6/bin/python3.9 -m pytest -k "not test_collection"
builder for '/nix/store/6k4zx2v0j7l71knf2khvghabcrcziq0j-python3.9-Shapely-1.7.1.drv' failed with exit code 138
cannot build derivation '/nix/store/qxil3x46jpy7mjllklcibbr9qnfs8762-python3.9-flask-admin-1.5.6.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/qkqigmkb3nazsjrylqll26l3jnimcpp5-buku-4.6.drv': 1 dependencies couldn't be built
error: build of '/nix/store/qkqigmkb3nazsjrylqll26l3jnimcpp5-buku-4.6.drv' failed
```
### Notify maintainers

@matthiasbeyer @Infinisil @Ma27

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 20.4.0, macOS 11.3.1`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.15`
 - channels(andg): `"nixpkgs-21.11pre313955.b72ad04a8a3"`
 - nixpkgs: `/Users/andg/.nix-defexpr/channels/nixpkgs`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
- buku
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/138085
