From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] gdal: 3.4.2 -> 3.5.2
Date: Wed, 29 Jun 2022 16:04:33 +0000
Message-ID: <179406.c1170176002@nixpkgs.nixlore.dev>
In-Reply-To: <179406@nixpkgs.nixlore.dev>
References: <179406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179406#issuecomment-1170176002
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 179406` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  7 packages marked as broken and skipped:

- python310Packages.basemap
- python310Packages.descartes
- python310Packages.worldengine
- python39Packages.basemap
- python39Packages.descartes
- python39Packages.worldengine
- worldengine-cli

  20 packages failed to build:

- apacheHttpdPackages.mod_tile (apacheHttpdPackages_2_4.mod_tile)
- gplates
- mapnik
- perl532Packages.Tirex
- perl534Packages.Tirex
- python310Packages.asf-search
- python310Packages.cartopy
- python310Packages.fiona
- python310Packages.geopandas
- python310Packages.osmnx
- python310Packages.rasterio
- python310Packages.wktutils
- python39Packages.asf-search
- python39Packages.cartopy
- python39Packages.fiona
- python39Packages.geopandas
- python39Packages.osmnx
- python39Packages.rasterio
- python39Packages.wktutils
- t-rex

  75 packages built:

- brunsli
- cloudcompare
- cura
- flatcam
- gdal (python310Packages.gdal)
- gdal_2
- geos
- gmt
- gnudatalanguage
- grass
- haskellPackages.hgeos
- lerc
- libLAS
- libgeotiff
- librttopo
- libspatialite
- mapcache
- mapproxy
- mapserver
- merkaartor
- moonraker
- openorienteering-mapper
- osmscout-server
- paraview
- pdal
- pdal_2_3
- postgresql11Packages.postgis
- postgresql12Packages.postgis
- postgresql13Packages.postgis
- postgresqlPackages.postgis (postgresql14Packages.postgis)
- python310Packages.aplpy
- python310Packages.flask-admin
- python310Packages.geoalchemy2
- python310Packages.imgaug
- python310Packages.mask-rcnn
- python310Packages.opensfm
- python310Packages.owslib
- python310Packages.preprocess-cancellation
- python310Packages.pygeos
- python310Packages.pygmt
- python310Packages.pyosmium
- python310Packages.pyproj
- python310Packages.python-mapnik
- python310Packages.shapely
- python310Packages.spectral-cube
- python310Packages.uranium
- python39Packages.aplpy
- python39Packages.flask-admin
- python39Packages.gdal
- python39Packages.geoalchemy2
- python39Packages.imgaug
- python39Packages.mask-rcnn
- python39Packages.opensfm
- python39Packages.owslib
- python39Packages.preprocess-cancellation
- python39Packages.pygeos
- python39Packages.pygmt
- python39Packages.pyosmium
- python39Packages.pyproj
- python39Packages.python-mapnik
- python39Packages.shapely
- python39Packages.spectral-cube
- python39Packages.uranium
- pytrainer
- qgis
- qgis-ltr
- qlandkartegt
- qmapshack
- readosm
- saga
- spatialite_tools
- sumo
- udig
- valhalla
- xastir
```
error: builder for '/nix/store/i8r2pi11sgmzlax272pwnzlzkpqjrsl0-gplates-2.3.0.drv' failed with exit code 1;
       last 10 log lines:
       >   If "boost_python310" provides a separate development package or SDK, be
       >   sure it has been installed.
       > Call Stack (most recent call first):
       >   /nix/store/5qvzph936rzbmzn63v81d6a7qdjcp67r-boost-1.75.0-dev/lib/cmake/Boost-1.75.0/BoostConfig.cmake:258 (boost_find_component)
       >   /nix/store/glq7agqbd4fg6lmc2pwh75malh1bvdbw-cmake-3.22.3/share/cmake-3.22/Modules/FindBoost.cmake:594 (find_package)
       >   src/CMakeLists.txt:221 (find_package)
       >
       >
       > -- Configuring incomplete, errors occurred!
       > See also "/build/gplates_2.3.0_src/build/CMakeFiles/CMakeOutput.log".
       For full logs, run 'nix log /nix/store/i8r2pi11sgmzlax272pwnzlzkpqjrsl0-gplates-2.3.0.drv'.
error: builder for '/nix/store/dbv2nfqamv084ydzjnkjrnya76vadai0-t-rex-0.14.3.drv' failed with exit code 101;
       last 10 log lines:
       >   cargo:rerun-if-env-changed=PKG_CONFIG_SYSROOT_DIR_x86_64-unknown-linux-gnu
       >   cargo:rerun-if-env-changed=PKG_CONFIG_SYSROOT_DIR_x86_64_unknown_linux_gnu
       >   cargo:rerun-if-env-changed=HOST_PKG_CONFIG_SYSROOT_DIR
       >   cargo:rerun-if-env-changed=PKG_CONFIG_SYSROOT_DIR
       >   cargo:rustc-cfg=gdal_sys_3_5_0
       >
       >   --- stderr
       >   thread 'main' panicked at 'No pre-built bindings available for GDAL version 3.5. Use `--features bindgen` to generate your own bindings.', /build/t-rex-0.14.3-vendor.tar.gz/gdal-sys/build.rs:220:17
       >   note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
       > warning: build failed, waiting for other jobs to finish...
       For full logs, run 'nix log /nix/store/dbv2nfqamv084ydzjnkjrnya76vadai0-t-rex-0.14.3.drv'.
error: builder for '/nix/store/xbbs7hscf28hn6khlh8h5hl19m6bc4m8-python3.9-rasterio-1.2.10.drv' failed with exit code 1;
       last 10 log lines:
       >   ╰─> See above for output.
       >
       >   note: This error originates from a subprocess, and is likely not a problem with pip.
       >   full command: /nix/store/as5aamjfk9da5napyp5hpn6hha6f7cmp-python3-3.9.13/bin/python3.9 /nix/store/knd4zvcmqys1mra2wm1vhmlkln8ky3nh-python3.9-pip-22.1.2/lib/python3.9/site-packages/pip/_vendor/pep517/in_
process/_in_process.py build_wheel /build/tmpl_mz7e_w
       >   cwd: /build/source
       >   Building wheel for rasterio (pyproject.toml) ... error
       >   ERROR: Failed building wheel for rasterio
       > Failed to build rasterio
       > ERROR: Failed to build one or more wheels
       >
       For full logs, run 'nix log /nix/store/xbbs7hscf28hn6khlh8h5hl19m6bc4m8-python3.9-rasterio-1.2.10.drv'.
error: builder for '/nix/store/nf8fncy3qx9h7vz866qyg9z350mhaxjz-python3.10-rasterio-1.2.10.drv' failed with exit code 1;
       last 10 log lines:
       >   ╰─> See above for output.
       >
       >   note: This error originates from a subprocess, and is likely not a problem with pip.
       >   full command: /nix/store/i6svmmq24wl4i10dx0m8blrpl3m3fq4b-python3-3.10.5/bin/python3.10 /nix/store/bwlp4fdf5gldsq5iw48i419c1dp23yca-python3.10-pip-22.1.2/lib/python3.10/site-packages/pip/_vendor/pep517/
in_process/_in_process.py build_wheel /build/tmp_poo_7ob
       >   cwd: /build/source                                                                                                                                                                                 [26/92]
       >   Building wheel for rasterio (pyproject.toml) ... error
       >   ERROR: Failed building wheel for rasterio
       > Failed to build rasterio
       > ERROR: Failed to build one or more wheels       >       For full logs, run 'nix log /nix/store/nf8fncy3qx9h7vz866qyg9z350mhaxjz-python3.10-rasterio-1.2.10.drv'.
error: builder for '/nix/store/f4pdwwmp49scy14kzb0dzdj3gfkh2q4a-python3.9-fiona-1.8.21.drv' failed with exit code 139;
       last 10 log lines:
       >   File "/nix/store/0h5iqclvqnk6mbgynqxns3vrgi312a66-python3.9-pytest-7.1.1/lib/python3.9/site-packages/_pytest/main.py", line 315 in pytest_cmdline_main       >   File "/nix/store/qv9q9y2d778vbxkz4m4clinr1w9rp2rk-python3.9-pluggy-1.0.0/lib/python3.9/site-packages/pluggy/_callers.py", line 39 in _multicall       >   File "/nix/store/qv9q9y2d778vbxkz4m4clinr1w9rp2rk-python3.9-pluggy-1.0.0/lib/python3.9/site-packages/pluggy/_manager.py", line 80 in _hookexec       >   File "/nix/store/qv9q9y2d778vbxkz4m4clinr1w9rp2rk-python3.9-pluggy-1.0.0/lib/python3.9/site-packages/pluggy/_hooks.py", line 265 in __call__       >   File "/nix/store/0h5iqclvqnk6mbgynqxns3vrgi312a66-python3.9-pytest-7.1.1/lib/python3.9/site-packages/_pytest/config/__init__.py", line 164 in main       >   File "/nix/store/0h5iqclvqnk6mbgynqxns3vrgi312a66-python3.9-pytest-7.1.1/lib/python3.9/site-packages/_pytest/config/__init__.py", line 187 in console_main       >   File "/nix/store/0h5iqclvqnk6mbgynqxns3vrgi312a66-python3.9-pytest-7.1.1/lib/python3.9/site-packages/pytest/__main__.py", line 5 in <module>
       >   File "/nix/store/as5aamjfk9da5napyp5hpn6hha6f7cmp-python3-3.9.13/lib/python3.9/runpy.py", line 87 in _run_code
       >   File "/nix/store/as5aamjfk9da5napyp5hpn6hha6f7cmp-python3-3.9.13/lib/python3.9/runpy.py", line 197 in _run_module_as_main
       > /nix/store/c8np98ks7hkax20dkirjbhmqw6kbg3w9-pytest-check-hook/nix-support/setup-hook: line 53:   483 Segmentation fault      (core dumped) /nix/store/as5aamjfk9da5napyp5hpn6hha6f7cmp-python3-3.9.13/bin/py
thon3.9 -m pytest -k "not http and not https and not wheel"
       For full logs, run 'nix log /nix/store/f4pdwwmp49scy14kzb0dzdj3gfkh2q4a-python3.9-fiona-1.8.21.drv'.
error: 1 dependencies of derivation '/nix/store/xbihp5lflmghqg9gxlvanw8v71hxdgpn-python3.9-cartopy-0.20.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/ip20gmd33ppsg12ciwvh256ayjxq5pq7-python3.9-geopandas-0.10.2.drv' failed to build
error: 2 dependencies of derivation '/nix/store/py472hlp0cjj30nrbk894iswg44jinqx-python3.9-osmnx-1.2.0.drv' failed to build
error: 2 dependencies of derivation '/nix/store/h598ywv1w0ndlg89a422lfkskg5v2ldb-python3.9-wktutils-1.1.5.drv' failed to build
error: 1 dependencies of derivation '/nix/store/a2g712x3b8wx3xxyx2fxyl3x2ipxsh77-python3.9-asf-search-3.2.2.drv' failed to build
error: builder for '/nix/store/vhbm3wg13jfmlvfjfayy8vxz68in3i6v-python3.10-fiona-1.8.21.drv' failed with exit code 139;
       last 10 log lines:
       >   File "/nix/store/2jkfr4ylndcvk0ac9hr3lq7xk28az6xj-python3.10-pluggy-1.0.0/lib/python3.10/site-packages/pluggy/_manager.py", line 80 in _hookexec
       >   File "/nix/store/2jkfr4ylndcvk0ac9hr3lq7xk28az6xj-python3.10-pluggy-1.0.0/lib/python3.10/site-packages/pluggy/_hooks.py", line 265 in __call__
       >   File "/nix/store/b2jin0yhd1jc8vh8iq6wvrk1jm3g399d-python3.10-pytest-7.1.1/lib/python3.10/site-packages/_pytest/config/__init__.py", line 164 in main
       >   File "/nix/store/b2jin0yhd1jc8vh8iq6wvrk1jm3g399d-python3.10-pytest-7.1.1/lib/python3.10/site-packages/_pytest/config/__init__.py", line 187 in console_main
       >   File "/nix/store/b2jin0yhd1jc8vh8iq6wvrk1jm3g399d-python3.10-pytest-7.1.1/lib/python3.10/site-packages/pytest/__main__.py", line 5 in <module>
       >   File "/nix/store/i6svmmq24wl4i10dx0m8blrpl3m3fq4b-python3-3.10.5/lib/python3.10/runpy.py", line 86 in _run_code
       >   File "/nix/store/i6svmmq24wl4i10dx0m8blrpl3m3fq4b-python3-3.10.5/lib/python3.10/runpy.py", line 196 in _run_module_as_main
       >
       > Extension modules: fiona._err, fiona._geometry, fiona._shim, fiona._env, fiona.schema, fiona.ogrext, fiona._crs, fiona._transform, _brotli, _cffi_backend (total: 10)
       > /nix/store/wq7dz4spsh6lzmrm452jfppx626li4rs-pytest-check-hook/nix-support/setup-hook: line 53:   483 Segmentation fault      (core dumped) /nix/store/i6svmmq24wl4i10dx0m8blrpl3m3fq4b-python3-3.10.5/bin/py
thon3.10 -m pytest -k "not http and not https and not wheel"
       For full logs, run 'nix log /nix/store/vhbm3wg13jfmlvfjfayy8vxz68in3i6v-python3.10-fiona-1.8.21.drv'.
error: 1 dependencies of derivation '/nix/store/b5mkkh2r6b0jsg5bib3222wb38w8z28z-python3.10-cartopy-0.20.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/8yfr3l2vndbf9i0msr6s6j3bqdjqd35n-python3.10-geopandas-0.10.2.drv' failed to build
error: 2 dependencies of derivation '/nix/store/gsmx7pwxrj8jcv3l0yxhz79hd4zqhp6w-python3.10-osmnx-1.2.0.drv' failed to build
error: 2 dependencies of derivation '/nix/store/dyckv11vg530kd1i8d3xpj3qm7wqjjaj-python3.10-wktutils-1.1.5.drv' failed to build
error: 1 dependencies of derivation '/nix/store/wij7xi79h9hpf77ikbpkriqq1jr69n68-python3.10-asf-search-3.2.2.drv' failed to build
error: 16 dependencies of derivation '/nix/store/y7xc0pid2mhfvwzww4hk3fbfrhpscszc-env.drv' failed to build
error: 1 dependencies of derivation '/nix/store/vhbqm5b847rqx7fa1g7k76zzdd9rbw6n-review-shell.drv' failed to build
```
