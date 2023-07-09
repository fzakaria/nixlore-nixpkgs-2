From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mapcache: fix build on linux
Date: Sun, 09 Jul 2023 21:57:24 +0000
Message-ID: <242411.c1627835565@nixpkgs.nixlore.dev>
In-Reply-To: <242411@nixpkgs.nixlore.dev>
References: <242411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242411#issuecomment-1627835565
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

darwin...
```
/private/tmp/nix-build-gdal-3.6.4.drv-0/source/autotest /private/tmp/nix-build-gdal-3.6.4.drv-0/source/build
============================= test session starts ==============================
platform darwin -- Python 3.10.12, pytest-7.2.1, pluggy-1.0.0
rootdir: /private/tmp/nix-build-gdal-3.6.4.drv-0/source/autotest, configfile: pytest.ini, testpaths: ogr, gcore, gdrivers, osr, alg, gnm, utilities, pyscripts
plugins: env-0.8.1
collecting 1010 items                                                          Fatal Python error: Segmentation fault
Current thread 0x0000000202c6a280 (most recent call first):
  File "/nix/store/yd736nnchrlj80i77na1dxyaxaazvsvh-gdal-3.6.4/lib/python3.10/site-packages/osgeo/ogr.py", line 7048 in Open
  File "/private/tmp/nix-build-gdal-3.6.4.drv-0/source/autotest/ogr/ogr_gpkg.py", line 83 in get_sqlite_version
  File "/private/tmp/nix-build-gdal-3.6.4.drv-0/source/autotest/ogr/ogr_gpkg.py", line 7019 in <module>
  File "/nix/store/r7n6hzy5janbv7bvrw2xax3sd9iwz40g-python3.10-pytest-7.2.1/lib/python3.10/site-packages/_pytest/assertion/rewrite.py", line 168 in exec_module
  File "<frozen importlib._bootstrap>", line 688 in _load_unlocked
  File "<frozen importlib._bootstrap>", line 1006 in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 1027 in _find_and_load
  File "<frozen importlib._bootstrap>", line 1050 in _gcd_import
  File "/nix/store/5cxanhipcbfxnrqgw2qsr3zqr4z711bj-python3-3.10.12/lib/python3.10/importlib/__init__.py", line 126 in import_module
  File "/nix/store/r7n6hzy5janbv7bvrw2xax3sd9iwz40g-python3.10-pytest-7.2.1/lib/python3.10/site-packages/_pytest/pathlib.py", line 533 in import_path
  File "/nix/store/r7n6hzy5janbv7bvrw2xax3sd9iwz40g-python3.10-pytest-7.2.1/lib/python3.10/site-packages/_pytest/python.py", line 618 in _importtestmodule
  File "/nix/store/r7n6hzy5janbv7bvrw2xax3sd9iwz40g-python3.10-pytest-7.2.1/lib/python3.10/site-packages/_pytest/python.py", line 529 in _getobj
  File "/nix/store/r7n6hzy5janbv7bvrw2xax3sd9iwz40g-python3.10-pytest-7.2.1/lib/python3.10/site-packages/_pytest/python.py", line 311 in obj
  File "/nix/store/r7n6hzy5janbv7bvrw2xax3sd9iwz40g-python3.10-pytest-7.2.1/lib/python3.10/site-packages/_pytest/python.py", line 546 in _inject_setup_module_fixture
  File "/nix/store/r7n6hzy5janbv7bvrw2xax3sd9iwz40g-python3.10-pytest-7.2.1/lib/python3.10/site-packages/_pytest/python.py", line 532 in collect
  File "/nix/store/r7n6hzy5janbv7bvrw2xax3sd9iwz40g-python3.10-pytest-7.2.1/lib/python3.10/site-packages/_pytest/runner.py", line 370 in <lambda>
  File "/nix/store/r7n6hzy5janbv7bvrw2xax3sd9iwz40g-python3.10-pytest-7.2.1/lib/python3.10/site-packages/_pytest/runner.py", line 339 in from_call
  File "/nix/store/r7n6hzy5janbv7bvrw2xax3sd9iwz40g-python3.10-pytest-7.2.1/lib/python3.10/site-packages/_pytest/runner.py", line 370 in pytest_make_collect_report
  File "/nix/store/b6wik9lxkwxc3z7ffi6sh5q5c30xkkw4-python3.10-pluggy-1.0.0/lib/python3.10/site-packages/pluggy/_callers.py", line 39 in _multicall
  File "/nix/store/b6wik9lxkwxc3z7ffi6sh5q5c30xkkw4-python3.10-pluggy-1.0.0/lib/python3.10/site-packages/pluggy/_manager.py", line 80 in _hookexec
  File "/nix/store/b6wik9lxkwxc3z7ffi6sh5q5c30xkkw4-python3.10-pluggy-1.0.0/lib/python3.10/site-packages/pluggy/_hooks.py", line 265 in __call__
  File "/nix/store/r7n6hzy5janbv7bvrw2xax3sd9iwz40g-python3.10-pytest-7.2.1/lib/python3.10/site-packages/_pytest/runner.py", line 538 in collect_one_node
  File "/nix/store/r7n6hzy5janbv7bvrw2xax3sd9iwz40g-python3.10-pytest-7.2.1/lib/python3.10/site-packages/_pytest/main.py", line 831 in genitems
  File "/nix/store/r7n6hzy5janbv7bvrw2xax3sd9iwz40g-python3.10-pytest-7.2.1/lib/python3.10/site-packages/_pytest/main.py", line 834 in genitems
  File "/nix/store/r7n6hzy5janbv7bvrw2xax3sd9iwz40g-python3.10-pytest-7.2.1/lib/python3.10/site-packages/_pytest/main.py", line 664 in perform_collect
  File "/nix/store/r7n6hzy5janbv7bvrw2xax3sd9iwz40g-python3.10-pytest-7.2.1/lib/python3.10/site-packages/_pytest/main.py", line 334 in pytest_collection
  File "/nix/store/b6wik9lxkwxc3z7ffi6sh5q5c30xkkw4-python3.10-pluggy-1.0.0/lib/python3.10/site-packages/pluggy/_callers.py", line 39 in _multicall
  File "/nix/store/b6wik9lxkwxc3z7ffi6sh5q5c30xkkw4-python3.10-pluggy-1.0.0/lib/python3.10/site-packages/pluggy/_manager.py", line 80 in _hookexec
  File "/nix/store/b6wik9lxkwxc3z7ffi6sh5q5c30xkkw4-python3.10-pluggy-1.0.0/lib/python3.10/site-packages/pluggy/_hooks.py", line 265 in __call__
  File "/nix/store/r7n6hzy5janbv7bvrw2xax3sd9iwz40g-python3.10-pytest-7.2.1/lib/python3.10/site-packages/_pytest/main.py", line 323 in _main
  File "/nix/store/r7n6hzy5janbv7bvrw2xax3sd9iwz40g-python3.10-pytest-7.2.1/lib/python3.10/site-packages/_pytest/main.py", line 270 in wrap_session
  File "/nix/store/r7n6hzy5janbv7bvrw2xax3sd9iwz40g-python3.10-pytest-7.2.1/lib/python3.10/site-packages/_pytest/main.py", line 317 in pytest_cmdline_main
  File "/nix/store/b6wik9lxkwxc3z7ffi6sh5q5c30xkkw4-python3.10-pluggy-1.0.0/lib/python3.10/site-packages/pluggy/_callers.py", line 39 in _multicall
  File "/nix/store/b6wik9lxkwxc3z7ffi6sh5q5c30xkkw4-python3.10-pluggy-1.0.0/lib/python3.10/site-packages/pluggy/_manager.py", line 80 in _hookexec
  File "/nix/store/b6wik9lxkwxc3z7ffi6sh5q5c30xkkw4-python3.10-pluggy-1.0.0/lib/python3.10/site-packages/pluggy/_hooks.py", line 265 in __call__
  File "/nix/store/r7n6hzy5janbv7bvrw2xax3sd9iwz40g-python3.10-pytest-7.2.1/lib/python3.10/site-packages/_pytest/config/__init__.py", line 167 in main
  File "/nix/store/r7n6hzy5janbv7bvrw2xax3sd9iwz40g-python3.10-pytest-7.2.1/lib/python3.10/site-packages/_pytest/config/__init__.py", line 190 in console_main
  File "/nix/store/r7n6hzy5janbv7bvrw2xax3sd9iwz40g-python3.10-pytest-7.2.1/lib/python3.10/site-packages/pytest/__main__.py", line 5 in <module>
  File "/nix/store/5cxanhipcbfxnrqgw2qsr3zqr4z711bj-python3-3.10.12/lib/python3.10/runpy.py", line 86 in _run_code
  File "/nix/store/5cxanhipcbfxnrqgw2qsr3zqr4z711bj-python3-3.10.12/lib/python3.10/runpy.py", line 196 in _run_module_as_main
Extension modules: osgeo._gdal, osgeo._gdalconst, osgeo._ogr, osgeo._osr (total: 4)
/nix/store/wviwafiacrw0rnfs5xh3ff2c1i9zjwhs-pytest-check-hook/nix-support/setup-hook: line 53: 46406 Segmentation fault: 11  /nix/store/5cxanhipcbfxnrqgw2qsr3zqr4z711bj-python3-3.10.12/bin/python3.10 -m pytest -k "not test_jp2openjpeg_45 and not test_transformer_dem_overrride_srs and not test_osr_ct_options_area_of_interest and not test_sentinel2_zipped and not test_SetPROJAuxDbPaths and not test_rda_download_queue" --ignore="gcore/vsis3.py" --ignore="gdrivers/gdalhttp.py" --ignore="gdrivers/wms.py"
/nix/store/rbws9384qkpv27v3m2k8lg42fz9ql1s1-stdenv-darwin/setup: line 1606: pop_var_context: head of shell_variables not a function context
error: builder for '/nix/store/r0fpqwrfvfnh6q9gfq19fqs3mhzm0jmc-gdal-3.6.4.drv' failed with exit code 139;
```
