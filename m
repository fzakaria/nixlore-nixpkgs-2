From: "NetaliDev" <NetaliDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: PowerDNS-Admin fails to build
Date: Sun, 29 Jan 2023 21:25:23 +0000
Message-ID: <213448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/213448
X-GitHub-Login: NetaliDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. go to a cloned nixpkgs-repo
2. make sure it is up to date
3. checkout the nixos-unstable branch
4. run `nix-build -A powerdns-admin`

### Build log

Build log
```
these 4 derivations will be built:
  /nix/store/1qgpa62q7g84fv045hzszqk33g315wni-python3.10-bravado-core-5.17.0.drv
  /nix/store/1xjf801c5xfqqqvmwh6778bgma49ba42-python3.10-Flask-Migrate-3.1.0.drv
  /nix/store/8zcnkaig6kgg57q5hrzffgzwz0j3b0dd-powerdns-admin-assets-0.3.0.drv
  /nix/store/8wpyhsg10d6pszkzw5q9rq2yaradnhg2-powerdns-admin-0.3.0.drv
building '/nix/store/1xjf801c5xfqqqvmwh6778bgma49ba42-python3.10-Flask-Migrate-3.1.0.drv'...
building '/nix/store/1qgpa62q7g84fv045hzszqk33g315wni-python3.10-bravado-core-5.17.0.drv'...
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
Sourcing python-catch-conflicts-hook.sh
Sourcing setuptools-check-hook
Using setuptoolsCheckPhase
Sourcing unittest-check-hook
Using unittestCheckPhase
Removing setuptoolsCheckPhase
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
Sourcing python-catch-conflicts-hook.sh
Sourcing setuptools-check-hook
Using setuptoolsCheckPhase
Sourcing pytest-check-hook
Using pytestCheckPhase
Removing setuptoolsCheckPhase
unpacking sources
unpacking sources
unpacking source archive /nix/store/qd6m7pb1jgl4x6v5i2z45hm8hjf8d522-source
unpacking source archive /nix/store/g3nbf9gf3w9cl6q1x96rvdp26yv8i8bq-source
source root is source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file source/tox.ini
patching sources
configuring
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file source/tox.ini
patching sources
configuring
no configure script, doing nothing
building
Executing setuptoolsBuildPhase
no configure script, doing nothing
building
Executing setuptoolsBuildPhase
/nix/store/0d7f64w6zqxvn411gas3bqvpcik84x82-python3.10-setuptools-65.6.3/lib/python3.10/site-packages/setuptools/dist.py:770: UserWarning: Usage of dash-separated 'description-file' will not be supported in future versions. Please use the underscore name 'description_file' instead
  warnings.warn(
running bdist_wheel
running bdist_wheel
The [wheel] section is deprecated. Use [bdist_wheel] instead.
running build
running build_py
running build
running build_py
creating build
creating build/lib
creating build/lib/flask_migrate
creating build
creating build/lib
creating build/lib/bravado_core
copying src/flask_migrate/__init__.py -> build/lib/flask_migrate
copying bravado_core/__init__.py -> build/lib/bravado_core
copying bravado_core/_compat.py -> build/lib/bravado_core
copying src/flask_migrate/cli.py -> build/lib/flask_migrate
copying bravado_core/_compat_typing.py -> build/lib/bravado_core
copying bravado_core/_decorators.py -> build/lib/bravado_core
running egg_info
copying bravado_core/content_type.py -> build/lib/bravado_core
copying bravado_core/docstring.py -> build/lib/bravado_core
copying bravado_core/exception.py -> build/lib/bravado_core
copying bravado_core/formatter.py -> build/lib/bravado_core
copying bravado_core/marshal.py -> build/lib/bravado_core
copying bravado_core/model.py -> build/lib/bravado_core
copying bravado_core/operation.py -> build/lib/bravado_core
copying bravado_core/param.py -> build/lib/bravado_core
copying bravado_core/request.py -> build/lib/bravado_core
copying bravado_core/resource.py -> build/lib/bravado_core
copying bravado_core/response.py -> build/lib/bravado_core
copying bravado_core/schema.py -> build/lib/bravado_core
copying bravado_core/security_definition.py -> build/lib/bravado_core
copying bravado_core/security_requirement.py -> build/lib/bravado_core
copying bravado_core/spec.py -> build/lib/bravado_core
copying bravado_core/spec_flattening.py -> build/lib/bravado_core
copying bravado_core/swagger20_validator.py -> build/lib/bravado_core
copying bravado_core/unmarshal.py -> build/lib/bravado_core
copying bravado_core/util.py -> build/lib/bravado_core
copying bravado_core/validate.py -> build/lib/bravado_core
copying bravado_core/py.typed -> build/lib/bravado_core
creating src/Flask_Migrate.egg-info
/nix/store/0d7f64w6zqxvn411gas3bqvpcik84x82-python3.10-setuptools-65.6.3/lib/python3.10/site-packages/setuptools/command/install.py:34: SetuptoolsDeprecationWarning: setup.py install is deprecated. Use build and pip and other standards-based tools.
  warnings.warn(
writing src/Flask_Migrate.egg-info/PKG-INFO
writing dependency_links to src/Flask_Migrate.egg-info/dependency_links.txt
writing entry points to src/Flask_Migrate.egg-info/entry_points.txt
writing requirements to src/Flask_Migrate.egg-info/requires.txt
writing top-level names to src/Flask_Migrate.egg-info/top_level.txt
writing manifest file 'src/Flask_Migrate.egg-info/SOURCES.txt'
installing to build/bdist.linux-x86_64/wheel
running install
reading manifest file 'src/Flask_Migrate.egg-info/SOURCES.txt'
reading manifest template 'MANIFEST.in'
adding license file 'LICENSE'
writing manifest file 'src/Flask_Migrate.egg-info/SOURCES.txt'
/nix/store/0d7f64w6zqxvn411gas3bqvpcik84x82-python3.10-setuptools-65.6.3/lib/python3.10/site-packages/setuptools/command/build_py.py:202: SetuptoolsDeprecationWarning:     Installing 'flask_migrate.templates.aioflask' as data is deprecated, please list it in `packages`.
    !!


    ############################
    # Package would be ignored #
    ############################
    Python recognizes 'flask_migrate.templates.aioflask' as an importable package,
    but it is not listed in the `packages` configuration of setuptools.

    'flask_migrate.templates.aioflask' has been automatically added to the distribution only
    because it may contain data files, but this behavior is likely to change
    in future versions of setuptools (and therefore is considered deprecated).

    Please make sure that 'flask_migrate.templates.aioflask' is included as a package by using
    the `packages` configuration field or the proper discovery methods
    (for example by using `find_namespace_packages(...)`/`find_namespace:`
    instead of `find_packages(...)`/`find:`).

    You can read more about "package discovery" and "data files" on setuptools
    documentation page.


!!

  check.warn(importable)
/nix/store/0d7f64w6zqxvn411gas3bqvpcik84x82-python3.10-setuptools-65.6.3/lib/python3.10/site-packages/setuptools/command/build_py.py:202: SetuptoolsDeprecationWarning:     Installing 'flask_migrate.templates' as data is deprecated, please list it in `packages`.
    !!


    ############################
    # Package would be ignored #
    ############################
    Python recognizes 'flask_migrate.templates' as an importable package,
    but it is not listed in the `packages` configuration of setuptools.

    'flask_migrate.templates' has been automatically added to the distribution only
    because it may contain data files, but this behavior is likely to change
    in future versions of setuptools (and therefore is considered deprecated).

    Please make sure that 'flask_migrate.templates' is included as a package by using
    the `packages` configuration field or the proper discovery methods
    (for example by using `find_namespace_packages(...)`/`find_namespace:`
    instead of `find_packages(...)`/`find:`).

    You can read more about "package discovery" and "data files" on setuptools
    documentation page.


!!

  check.warn(importable)
/nix/store/0d7f64w6zqxvn411gas3bqvpcik84x82-python3.10-setuptools-65.6.3/lib/python3.10/site-packages/setuptools/command/build_py.py:202: SetuptoolsDeprecationWarning:     Installing 'flask_migrate.templates.flask' as data is deprecated, please list it in `packages`.
    !!


    ############################
    # Package would be ignored #
    ############################
    Python recognizes 'flask_migrate.templates.flask' as an importable package,
    but it is not listed in the `packages` configuration of setuptools.

    'flask_migrate.templates.flask' has been automatically added to the distribution only
    because it may contain data files, but this behavior is likely to change
    in future versions of setuptools (and therefore is considered deprecated).

    Please make sure that 'flask_migrate.templates.flask' is included as a package by using
    the `packages` configuration field or the proper discovery methods
    (for example by using `find_namespace_packages(...)`/`find_namespace:`
    instead of `find_packages(...)`/`find:`).

    You can read more about "package discovery" and "data files" on setuptools
    documentation page.


!!

  check.warn(importable)
creating build/lib/flask_migrate/templates
creating build/lib/flask_migrate/templates/aioflask
copying src/flask_migrate/templates/aioflask/README -> build/lib/flask_migrate/templates/aioflask
copying src/flask_migrate/templates/aioflask/alembic.ini.mako -> build/lib/flask_migrate/templates/aioflask
copying src/flask_migrate/templates/aioflask/env.py -> build/lib/flask_migrate/templates/aioflask
copying src/flask_migrate/templates/aioflask/script.py.mako -> build/lib/flask_migrate/templates/aioflask
creating build/lib/flask_migrate/templates/aioflask-multidb
copying src/flask_migrate/templates/aioflask-multidb/README -> build/lib/flask_migrate/templates/aioflask-multidb
copying src/flask_migrate/templates/aioflask-multidb/alembic.ini.mako -> build/lib/flask_migrate/templates/aioflask-multidb
copying src/flask_migrate/templates/aioflask-multidb/env.py -> build/lib/flask_migrate/templates/aioflask-multidb
copying src/flask_migrate/templates/aioflask-multidb/script.py.mako -> build/lib/flask_migrate/templates/aioflask-multidb
creating build/lib/flask_migrate/templates/flask
copying src/flask_migrate/templates/flask/README -> build/lib/flask_migrate/templates/flask
copying src/flask_migrate/templates/flask/alembic.ini.mako -> build/lib/flask_migrate/templates/flask
copying src/flask_migrate/templates/flask/env.py -> build/lib/flask_migrate/templates/flask
copying src/flask_migrate/templates/flask/script.py.mako -> build/lib/flask_migrate/templates/flask
creating build/lib/flask_migrate/templates/flask-multidb
copying src/flask_migrate/templates/flask-multidb/README -> build/lib/flask_migrate/templates/flask-multidb
running install_lib
copying src/flask_migrate/templates/flask-multidb/alembic.ini.mako -> build/lib/flask_migrate/templates/flask-multidb
copying src/flask_migrate/templates/flask-multidb/env.py -> build/lib/flask_migrate/templates/flask-multidb
copying src/flask_migrate/templates/flask-multidb/script.py.mako -> build/lib/flask_migrate/templates/flask-multidb
creating build/bdist.linux-x86_64
creating build/bdist.linux-x86_64/wheel
creating build/bdist.linux-x86_64/wheel/bravado_core
copying build/lib/bravado_core/__init__.py -> build/bdist.linux-x86_64/wheel/bravado_core
copying build/lib/bravado_core/_compat.py -> build/bdist.linux-x86_64/wheel/bravado_core
copying build/lib/bravado_core/_compat_typing.py -> build/bdist.linux-x86_64/wheel/bravado_core
copying build/lib/bravado_core/_decorators.py -> build/bdist.linux-x86_64/wheel/bravado_core
copying build/lib/bravado_core/content_type.py -> build/bdist.linux-x86_64/wheel/bravado_core
copying build/lib/bravado_core/docstring.py -> build/bdist.linux-x86_64/wheel/bravado_core
/nix/store/0d7f64w6zqxvn411gas3bqvpcik84x82-python3.10-setuptools-65.6.3/lib/python3.10/site-packages/setuptools/command/install.py:34: SetuptoolsDeprecationWarning: setup.py install is deprecated. Use build and pip and other standards-based tools.
  warnings.warn(
copying build/lib/bravado_core/exception.py -> build/bdist.linux-x86_64/wheel/bravado_core
copying build/lib/bravado_core/formatter.py -> build/bdist.linux-x86_64/wheel/bravado_core
copying build/lib/bravado_core/marshal.py -> build/bdist.linux-x86_64/wheel/bravado_core
copying build/lib/bravado_core/model.py -> build/bdist.linux-x86_64/wheel/bravado_core
copying build/lib/bravado_core/operation.py -> build/bdist.linux-x86_64/wheel/bravado_core
copying build/lib/bravado_core/param.py -> build/bdist.linux-x86_64/wheel/bravado_core
copying build/lib/bravado_core/request.py -> build/bdist.linux-x86_64/wheel/bravado_core
copying build/lib/bravado_core/resource.py -> build/bdist.linux-x86_64/wheel/bravado_core
copying build/lib/bravado_core/response.py -> build/bdist.linux-x86_64/wheel/bravado_core
copying build/lib/bravado_core/schema.py -> build/bdist.linux-x86_64/wheel/bravado_core
copying build/lib/bravado_core/security_definition.py -> build/bdist.linux-x86_64/wheel/bravado_core
copying build/lib/bravado_core/security_requirement.py -> build/bdist.linux-x86_64/wheel/bravado_core
copying build/lib/bravado_core/spec.py -> build/bdist.linux-x86_64/wheel/bravado_core
copying build/lib/bravado_core/spec_flattening.py -> build/bdist.linux-x86_64/wheel/bravado_core
copying build/lib/bravado_core/swagger20_validator.py -> build/bdist.linux-x86_64/wheel/bravado_core
copying build/lib/bravado_core/unmarshal.py -> build/bdist.linux-x86_64/wheel/bravado_core
copying build/lib/bravado_core/util.py -> build/bdist.linux-x86_64/wheel/bravado_core
copying build/lib/bravado_core/validate.py -> build/bdist.linux-x86_64/wheel/bravado_core
copying build/lib/bravado_core/py.typed -> build/bdist.linux-x86_64/wheel/bravado_core
running install_egg_info
installing to build/bdist.linux-x86_64/wheel
running install
running install_lib
creating build/bdist.linux-x86_64
creating build/bdist.linux-x86_64/wheel
creating build/bdist.linux-x86_64/wheel/flask_migrate
copying build/lib/flask_migrate/__init__.py -> build/bdist.linux-x86_64/wheel/flask_migrate
copying build/lib/flask_migrate/cli.py -> build/bdist.linux-x86_64/wheel/flask_migrate
creating build/bdist.linux-x86_64/wheel/flask_migrate/templates
running egg_info
creating build/bdist.linux-x86_64/wheel/flask_migrate/templates/aioflask
creating bravado_core.egg-info
copying build/lib/flask_migrate/templates/aioflask/README -> build/bdist.linux-x86_64/wheel/flask_migrate/templates/aioflask
copying build/lib/flask_migrate/templates/aioflask/alembic.ini.mako -> build/bdist.linux-x86_64/wheel/flask_migrate/templates/aioflask
copying build/lib/flask_migrate/templates/aioflask/env.py -> build/bdist.linux-x86_64/wheel/flask_migrate/templates/aioflask
copying build/lib/flask_migrate/templates/aioflask/script.py.mako -> build/bdist.linux-x86_64/wheel/flask_migrate/templates/aioflask
creating build/bdist.linux-x86_64/wheel/flask_migrate/templates/aioflask-multidb
copying build/lib/flask_migrate/templates/aioflask-multidb/README -> build/bdist.linux-x86_64/wheel/flask_migrate/templates/aioflask-multidb
copying build/lib/flask_migrate/templates/aioflask-multidb/alembic.ini.mako -> build/bdist.linux-x86_64/wheel/flask_migrate/templates/aioflask-multidb
copying build/lib/flask_migrate/templates/aioflask-multidb/env.py -> build/bdist.linux-x86_64/wheel/flask_migrate/templates/aioflask-multidb
copying build/lib/flask_migrate/templates/aioflask-multidb/script.py.mako -> build/bdist.linux-x86_64/wheel/flask_migrate/templates/aioflask-multidb
creating build/bdist.linux-x86_64/wheel/flask_migrate/templates/flask
copying build/lib/flask_migrate/templates/flask/README -> build/bdist.linux-x86_64/wheel/flask_migrate/templates/flask
copying build/lib/flask_migrate/templates/flask/alembic.ini.mako -> build/bdist.linux-x86_64/wheel/flask_migrate/templates/flask
copying build/lib/flask_migrate/templates/flask/env.py -> build/bdist.linux-x86_64/wheel/flask_migrate/templates/flask
copying build/lib/flask_migrate/templates/flask/script.py.mako -> build/bdist.linux-x86_64/wheel/flask_migrate/templates/flask
creating build/bdist.linux-x86_64/wheel/flask_migrate/templates/flask-multidb
copying build/lib/flask_migrate/templates/flask-multidb/README -> build/bdist.linux-x86_64/wheel/flask_migrate/templates/flask-multidb
copying build/lib/flask_migrate/templates/flask-multidb/alembic.ini.mako -> build/bdist.linux-x86_64/wheel/flask_migrate/templates/flask-multidb
writing bravado_core.egg-info/PKG-INFO
copying build/lib/flask_migrate/templates/flask-multidb/env.py -> build/bdist.linux-x86_64/wheel/flask_migrate/templates/flask-multidb
copying build/lib/flask_migrate/templates/flask-multidb/script.py.mako -> build/bdist.linux-x86_64/wheel/flask_migrate/templates/flask-multidb
writing dependency_links to bravado_core.egg-info/dependency_links.txt
running install_egg_info
writing requirements to bravado_core.egg-info/requires.txt
writing top-level names to bravado_core.egg-info/top_level.txt
writing manifest file 'bravado_core.egg-info/SOURCES.txt'
reading manifest file 'bravado_core.egg-info/SOURCES.txt'
reading manifest template 'MANIFEST.in'
adding license file 'LICENSE.txt'
Copying src/Flask_Migrate.egg-info to build/bdist.linux-x86_64/wheel/Flask_Migrate-3.1.0-py3.10.egg-info
writing manifest file 'bravado_core.egg-info/SOURCES.txt'
Copying bravado_core.egg-info to build/bdist.linux-x86_64/wheel/bravado_core-5.17.0-py3.10.egg-info
running install_scripts
running install_scripts
adding license file "LICENSE" (matched pattern "LICEN[CS]E*")
creating build/bdist.linux-x86_64/wheel/Flask_Migrate-3.1.0.dist-info/WHEEL
creating 'dist/Flask_Migrate-3.1.0-py3-none-any.whl' and adding 'build/bdist.linux-x86_64/wheel' to it
adding 'flask_migrate/__init__.py'
adding 'flask_migrate/cli.py'
adding 'flask_migrate/templates/aioflask/README'
adding 'flask_migrate/templates/aioflask/alembic.ini.mako'
adding license file "LICENSE.txt" (matched pattern "LICEN[CS]E*")
adding 'flask_migrate/templates/aioflask/env.py'
adding 'flask_migrate/templates/aioflask/script.py.mako'
adding 'flask_migrate/templates/aioflask-multidb/README'
creating build/bdist.linux-x86_64/wheel/bravado_core-5.17.0.dist-info/WHEEL
adding 'flask_migrate/templates/aioflask-multidb/alembic.ini.mako'
adding 'flask_migrate/templates/aioflask-multidb/env.py'
creating 'dist/bravado_core-5.17.0-py2.py3-none-any.whl' and adding 'build/bdist.linux-x86_64/wheel' to it
adding 'flask_migrate/templates/aioflask-multidb/script.py.mako'
adding 'flask_migrate/templates/flask/README'
adding 'bravado_core/__init__.py'
adding 'flask_migrate/templates/flask/alembic.ini.mako'
adding 'bravado_core/_compat.py'
adding 'flask_migrate/templates/flask/env.py'
adding 'bravado_core/_compat_typing.py'
adding 'flask_migrate/templates/flask/script.py.mako'
adding 'flask_migrate/templates/flask-multidb/README'
adding 'bravado_core/_decorators.py'
adding 'flask_migrate/templates/flask-multidb/alembic.ini.mako'
adding 'bravado_core/content_type.py'
adding 'flask_migrate/templates/flask-multidb/env.py'
adding 'bravado_core/docstring.py'
adding 'flask_migrate/templates/flask-multidb/script.py.mako'
adding 'bravado_core/exception.py'
adding 'Flask_Migrate-3.1.0.dist-info/LICENSE'
adding 'bravado_core/formatter.py'
adding 'Flask_Migrate-3.1.0.dist-info/METADATA'
adding 'Flask_Migrate-3.1.0.dist-info/WHEEL'
adding 'Flask_Migrate-3.1.0.dist-info/entry_points.txt'
adding 'Flask_Migrate-3.1.0.dist-info/top_level.txt'
adding 'bravado_core/marshal.py'
adding 'Flask_Migrate-3.1.0.dist-info/RECORD'
removing build/bdist.linux-x86_64/wheel
adding 'bravado_core/model.py'
adding 'bravado_core/operation.py'
adding 'bravado_core/param.py'
adding 'bravado_core/py.typed'
adding 'bravado_core/request.py'
adding 'bravado_core/resource.py'
adding 'bravado_core/response.py'
adding 'bravado_core/schema.py'
adding 'bravado_core/security_definition.py'
adding 'bravado_core/security_requirement.py'
adding 'bravado_core/spec.py'
adding 'bravado_core/spec_flattening.py'
adding 'bravado_core/swagger20_validator.py'
adding 'bravado_core/unmarshal.py'
adding 'bravado_core/util.py'
adding 'bravado_core/validate.py'
adding 'bravado_core-5.17.0.dist-info/LICENSE.txt'
adding 'bravado_core-5.17.0.dist-info/METADATA'
adding 'bravado_core-5.17.0.dist-info/WHEEL'
adding 'bravado_core-5.17.0.dist-info/top_level.txt'
adding 'bravado_core-5.17.0.dist-info/RECORD'
removing build/bdist.linux-x86_64/wheel
Finished executing setuptoolsBuildPhase
installing
Executing pipInstallPhase
/build/source/dist /build/source
Finished executing setuptoolsBuildPhase
installing
Executing pipInstallPhase
/build/source/dist /build/source
Processing ./Flask_Migrate-3.1.0-py3-none-any.whl
Requirement already satisfied: Flask-SQLAlchemy>=1.0 in /nix/store/v31zmd2g1vw3ci18agil5zrsyjlw2437-python3.10-Flask-SQLAlchemy-3.0.2/lib/python3.10/site-packages (from Flask-Migrate==3.1.0) (3.0.2)
Requirement already satisfied: alembic>=0.7 in /nix/store/y6xd60603qcgf0s94rkphv6mg69fm6g4-python3.10-alembic-1.9.1/lib/python3.10/site-packages (from Flask-Migrate==3.1.0) (1.9.1)
Requirement already satisfied: Flask>=0.9 in /nix/store/76bxygfwkqdy4iapnqb3knfb6igv30df-python3.10-flask-2.2.2/lib/python3.10/site-packages (from Flask-Migrate==3.1.0) (2.2.2)
Processing ./bravado_core-5.17.0-py2.py3-none-any.whl
Requirement already satisfied: SQLAlchemy>=1.3.0 in /nix/store/cm6r2gmgni8805iljzzspbrbbvffw11i-python3.10-SQLAlchemy-1.4.46/lib/python3.10/site-packages (from alembic>=0.7->Flask-Migrate==3.1.0) (1.4.46)
Requirement already satisfied: Mako in /nix/store/nqspf2hr7928xgjlvsj98m0skn6imzi0-python3.10-Mako-1.2.4/lib/python3.10/site-packages (from alembic>=0.7->Flask-Migrate==3.1.0) (1.2.4)
Requirement already satisfied: itsdangerous>=2.0 in /nix/store/frpi0rwjv5jzzjf4xscfyb4lmr38j4jr-python3.10-itsdangerous-2.1.2/lib/python3.10/site-packages (from Flask>=0.9->Flask-Migrate==3.1.0) (2.1.2)
Requirement already satisfied: Jinja2>=3.0 in /nix/store/8khw663wx1lkjrfgiz6xf6rc895848n3-python3.10-Jinja2-3.1.2/lib/python3.10/site-packages (from Flask>=0.9->Flask-Migrate==3.1.0) (3.1.2)
Requirement already satisfied: click>=8.0 in /nix/store/whih1qwwfq8a4zyzx2kdnpjvwdr9b83k-python3.10-click-8.1.3/lib/python3.10/site-packages (from Flask>=0.9->Flask-Migrate==3.1.0) (8.1.3)
Requirement already satisfied: Werkzeug>=2.2.2 in /nix/store/v77g3i49rmrr4nm0cnxq7l7yl4avn0g5-python3.10-werkzeug-2.2.2/lib/python3.10/site-packages (from Flask>=0.9->Flask-Migrate==3.1.0) (2.2.2)
Requirement already satisfied: jsonschema[format]>=2.5.1 in /nix/store/fzxc9y61vsgbymqzawqh5p7b2v1xlbz8-python3.10-jsonschema-3.2.0/lib/python3.10/site-packages (from bravado-core==5.17.0) (3.2.0)
Requirement already satisfied: python-dateutil in /nix/store/h8qnwa0hzrblmr262b0d1qixi0x63ahi-python3.10-python-dateutil-2.8.2/lib/python3.10/site-packages (from bravado-core==5.17.0) (2.8.2)
Requirement already satisfied: msgpack>=0.5.2 in /nix/store/aba44409nkam0zi2szih5dfxdxj4yzj0-python3.10-msgpack-1.0.4/lib/python3.10/site-packages (from bravado-core==5.17.0) (1.0.4)
Requirement already satisfied: swagger-spec-validator>=2.0.1 in /nix/store/4qf0z8lj761zfh3db4hjqrj5p12z2lir-python3.10-swagger-spec-validator-2.7.4/lib/python3.10/site-packages (from bravado-core==5.17.0) (2.7.4)
Requirement already satisfied: six in /nix/store/16q13sv9mq8xdas1f7rka0nq95bp4lxy-python3.10-six-1.16.0/lib/python3.10/site-packages (from bravado-core==5.17.0) (1.16.0)
Requirement already satisfied: pytz in /nix/store/h512sl383kkc5lhh4pxsb3i4jcwzhlgr-python3.10-pytz-2022.7/lib/python3.10/site-packages (from bravado-core==5.17.0) (2022.7)
Requirement already satisfied: simplejson in /nix/store/acscqa6z9kk08mpj6xdawgwahrkcyqxi-python3.10-simplejson-3.18.0/lib/python3.10/site-packages (from bravado-core==5.17.0) (3.18.0)
Requirement already satisfied: pyyaml in /nix/store/xvjq6vyq10rbrry0wrwiyb8i0gmca2qv-python3.10-pyyaml-6.0/lib/python3.10/site-packages (from bravado-core==5.17.0) (6.0)
Requirement already satisfied: jsonref in /nix/store/hbnya9bhkhs3s7ban15lddihd6w567k3-python3.10-jsonref-1.0.1/lib/python3.10/site-packages (from bravado-core==5.17.0) (1.0.1)
Requirement already satisfied: MarkupSafe>=2.0 in /nix/store/iddyra6ah211hxyj80lwvn2xp1map6vj-python3.10-markupsafe-2.1.1/lib/python3.10/site-packages (from Jinja2>=3.0->Flask>=0.9->Flask-Migrate==3.1.0) (2.1.1)
Requirement already satisfied: attrs>=17.4.0 in /nix/store/8cs2lmjl363sa1v292zgzyb938apc2p2-python3.10-attrs-22.2.0/lib/python3.10/site-packages (from jsonschema[format]>=2.5.1->bravado-core==5.17.0) (22.2.0)
Requirement already satisfied: pyrsistent>=0.14.0 in /nix/store/98nm0bdiw3x59s5mz8bx81dx2ywh513q-python3.10-pyrsistent-0.19.3/lib/python3.10/site-packages (from jsonschema[format]>=2.5.1->bravado-core==5.17.0) (0.19.3)
Requirement already satisfied: setuptools in /nix/store/0d7f64w6zqxvn411gas3bqvpcik84x82-python3.10-setuptools-65.6.3/lib/python3.10/site-packages (from jsonschema[format]>=2.5.1->bravado-core==5.17.0) (65.6.3.post0)
Requirement already satisfied: idna in /nix/store/6zi9j2j0371cp4bcnm46dxnfrnhdgjin-python3.10-idna-3.4/lib/python3.10/site-packages (from jsonschema[format]>=2.5.1->bravado-core==5.17.0) (3.4)
Requirement already satisfied: strict-rfc3339 in /nix/store/9nk8aw1ym1lxbz5l063lzg4viryhs9h6-python3.10-strict-rfc3339-0.7/lib/python3.10/site-packages (from jsonschema[format]>=2.5.1->bravado-core==5.17.0) (0.7)
Requirement already satisfied: rfc3987 in /nix/store/a5rx1g8wha23hgqkvmz68xb1vgzm2vyb-python3.10-rfc3987-1.3.8/lib/python3.10/site-packages (from jsonschema[format]>=2.5.1->bravado-core==5.17.0) (1.3.8)
Requirement already satisfied: jsonpointer>1.13 in /nix/store/k8pjl00fsxsa33f0bh6dib8267qsv0hi-python3.10-jsonpointer-2.3/lib/python3.10/site-packages (from jsonschema[format]>=2.5.1->bravado-core==5.17.0) (2.3)
Requirement already satisfied: webcolors in /nix/store/rkpd56n2lkl4lvy1bdlbwmafhzcix2j1-python3.10-webcolors-1.12/lib/python3.10/site-packages (from jsonschema[format]>=2.5.1->bravado-core==5.17.0) (1.12)
Requirement already satisfied: greenlet!=0.4.17 in /nix/store/59zl0w8fd9w13gdbg9hadiljbjfaxz2f-python3.10-greenlet-2.0.1/lib/python3.10/site-packages (from SQLAlchemy>=1.3.0->alembic>=0.7->Flask-Migrate==3.1.0) (2.0.1)
Installing collected packages: Flask-Migrate
Successfully installed Flask-Migrate-3.1.0
Installing collected packages: bravado-core
Successfully installed bravado-core-5.17.0
/build/source
Finished executing pipInstallPhase
pythonOutputDistPhase
Executing pythonOutputDistPhase
Finished executing pythonOutputDistPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/d9raqrj19sb7azdwm9ckil7313kw17ip-python3.10-Flask-Migrate-3.1.0
checking for references to /build/ in /nix/store/d9raqrj19sb7azdwm9ckil7313kw17ip-python3.10-Flask-Migrate-3.1.0...
patching script interpreter paths in /nix/store/d9raqrj19sb7azdwm9ckil7313kw17ip-python3.10-Flask-Migrate-3.1.0
strip is /nix/store/iiq295j1z4q1sxmdbrl2j8ma3l5ns4wr-gcc-wrapper-11.3.0/bin/strip
stripping (with command strip and flags -S) in  /nix/store/d9raqrj19sb7azdwm9ckil7313kw17ip-python3.10-Flask-Migrate-3.1.0/lib
/build/source
Finished executing pipInstallPhase
pythonOutputDistPhase
Executing pythonOutputDistPhase
Finished executing pythonOutputDistPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/9pqi2xqdzjwzn78sqb1511v4hpxkqigh-python3.10-bravado-core-5.17.0
checking for references to /build/ in /nix/store/9pqi2xqdzjwzn78sqb1511v4hpxkqigh-python3.10-bravado-core-5.17.0...
patching script interpreter paths in /nix/store/9pqi2xqdzjwzn78sqb1511v4hpxkqigh-python3.10-bravado-core-5.17.0
strip is /nix/store/iiq295j1z4q1sxmdbrl2j8ma3l5ns4wr-gcc-wrapper-11.3.0/bin/strip
stripping (with command strip and flags -S) in  /nix/store/9pqi2xqdzjwzn78sqb1511v4hpxkqigh-python3.10-bravado-core-5.17.0/lib
shrinking RPATHs of ELF executables and libraries in /nix/store/3bpr1wxgfyqmzplfryn6mkc1gdiwflm9-python3.10-Flask-Migrate-3.1.0-dist
checking for references to /build/ in /nix/store/3bpr1wxgfyqmzplfryn6mkc1gdiwflm9-python3.10-Flask-Migrate-3.1.0-dist...
patching script interpreter paths in /nix/store/3bpr1wxgfyqmzplfryn6mkc1gdiwflm9-python3.10-Flask-Migrate-3.1.0-dist
strip is /nix/store/iiq295j1z4q1sxmdbrl2j8ma3l5ns4wr-gcc-wrapper-11.3.0/bin/strip
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
running install tests
no Makefile or custom installCheckPhase, doing nothing
pythonCatchConflictsPhase
shrinking RPATHs of ELF executables and libraries in /nix/store/1g1c68mvrhlg9jjqpqrx7q6dnxccibqf-python3.10-bravado-core-5.17.0-dist
checking for references to /build/ in /nix/store/1g1c68mvrhlg9jjqpqrx7q6dnxccibqf-python3.10-bravado-core-5.17.0-dist...
patching script interpreter paths in /nix/store/1g1c68mvrhlg9jjqpqrx7q6dnxccibqf-python3.10-bravado-core-5.17.0-dist
strip is /nix/store/iiq295j1z4q1sxmdbrl2j8ma3l5ns4wr-gcc-wrapper-11.3.0/bin/strip
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
running install tests
no Makefile or custom installCheckPhase, doing nothing
pythonCatchConflictsPhase
pythonRemoveBinBytecodePhase
pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: flask_migrate
pythonRemoveBinBytecodePhase
pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: bravado_core
pytestCheckPhase
Executing pytestCheckPhase
unittestCheckPhase
Executing unittestCheckPhase
INTERNALERROR> Traceback (most recent call last):
INTERNALERROR>   File "/nix/store/z5pkmmsdg3bmb35pmsv4rjca1qi7dbnf-python3.10-pytest-7.2.0/lib/python3.10/site-packages/_pytest/main.py", line 266, in wrap_session
INTERNALERROR>     config._do_configure()
INTERNALERROR>   File "/nix/store/z5pkmmsdg3bmb35pmsv4rjca1qi7dbnf-python3.10-pytest-7.2.0/lib/python3.10/site-packages/_pytest/config/__init__.py", line 1037, in _do_configure
INTERNALERROR>     self.hook.pytest_configure.call_historic(kwargs=dict(config=self))
INTERNALERROR>   File "/nix/store/nfc23lmkaj5ypkazsrynh5w9isgdp2k5-python3.10-pluggy-1.0.0/lib/python3.10/site-packages/pluggy/_hooks.py", line 277, in call_historic
INTERNALERROR>     res = self._hookexec(self.name, self.get_hookimpls(), kwargs, False)
INTERNALERROR>   File "/nix/store/nfc23lmkaj5ypkazsrynh5w9isgdp2k5-python3.10-pluggy-1.0.0/lib/python3.10/site-packages/pluggy/_manager.py", line 80, in _hookexec
INTERNALERROR>     return self._inner_hookexec(hook_name, methods, kwargs, firstresult)
INTERNALERROR>   File "/nix/store/nfc23lmkaj5ypkazsrynh5w9isgdp2k5-python3.10-pluggy-1.0.0/lib/python3.10/site-packages/pluggy/_callers.py", line 60, in _multicall
INTERNALERROR>     return outcome.get_result()
INTERNALERROR>   File "/nix/store/nfc23lmkaj5ypkazsrynh5w9isgdp2k5-python3.10-pluggy-1.0.0/lib/python3.10/site-packages/pluggy/_result.py", line 60, in get_result
INTERNALERROR>     raise ex[1].with_traceback(ex[2])
INTERNALERROR>   File "/nix/store/nfc23lmkaj5ypkazsrynh5w9isgdp2k5-python3.10-pluggy-1.0.0/lib/python3.10/site-packages/pluggy/_callers.py", line 39, in _multicall
INTERNALERROR>     res = hook_impl.function(*args)
INTERNALERROR>   File "/nix/store/4cl7q8kmk5vr4ivrffclvfj16dvsrcgy-python3.10-pytest-benchmark-3.4.1/lib/python3.10/site-packages/pytest_benchmark/plugin.py", line 440, in pytest_configure
INTERNALERROR>     bs = config._benchmarksession = BenchmarkSession(config)
INTERNALERROR>   File "/nix/store/4cl7q8kmk5vr4ivrffclvfj16dvsrcgy-python3.10-pytest-benchmark-3.4.1/lib/python3.10/site-packages/pytest_benchmark/session.py", line 38, in __init__
INTERNALERROR>     self.logger = Logger(level, config=config)
INTERNALERROR>   File "/nix/store/4cl7q8kmk5vr4ivrffclvfj16dvsrcgy-python3.10-pytest-benchmark-3.4.1/lib/python3.10/site-packages/pytest_benchmark/logger.py", line 20, in __init__
INTERNALERROR>     self.term = py.io.TerminalWriter(file=sys.stderr)
INTERNALERROR> AttributeError: module 'py' has no attribute 'io'
/nix/store/chilfhdcsnmwjl7igrw26j1lrc0zar35-stdenv-linux/setup: line 1570: pop_var_context: head of shell_variables not a function context
error: builder for '/nix/store/1qgpa62q7g84fv045hzszqk33g315wni-python3.10-bravado-core-5.17.0.drv' failed with exit code 3;
       last 10 log lines:
       > INTERNALERROR>   File "/nix/store/nfc23lmkaj5ypkazsrynh5w9isgdp2k5-python3.10-pluggy-1.0.0/lib/python3.10/site-packages/pluggy/_callers.py", line 39, in _multicall
       > INTERNALERROR>     res = hook_impl.function(*args)
       > INTERNALERROR>   File "/nix/store/4cl7q8kmk5vr4ivrffclvfj16dvsrcgy-python3.10-pytest-benchmark-3.4.1/lib/python3.10/site-packages/pytest_benchmark/plugin.py", line 440, in pytest_configure
       > INTERNALERROR>     bs = config._benchmarksession = BenchmarkSession(config)
       > INTERNALERROR>   File "/nix/store/4cl7q8kmk5vr4ivrffclvfj16dvsrcgy-python3.10-pytest-benchmark-3.4.1/lib/python3.10/site-packages/pytest_benchmark/session.py", line 38, in __init__
       > INTERNALERROR>     self.logger = Logger(level, config=config)
       > INTERNALERROR>   File "/nix/store/4cl7q8kmk5vr4ivrffclvfj16dvsrcgy-python3.10-pytest-benchmark-3.4.1/lib/python3.10/site-packages/pytest_benchmark/logger.py", line 20, in __init__
       > INTERNALERROR>     self.term = py.io.TerminalWriter(file=sys.stderr)
       > INTERNALERROR> AttributeError: module 'py' has no attribute 'io'
       > /nix/store/chilfhdcsnmwjl7igrw26j1lrc0zar35-stdenv-linux/setup: line 1570: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix log /nix/store/1qgpa62q7g84fv045hzszqk33g315wni-python3.10-bravado-core-5.17.0.drv'.
error: 1 dependencies of derivation '/nix/store/8wpyhsg10d6pszkzw5q9rq2yaradnhg2-powerdns-admin-0.3.0.drv' failed to build
```
### Additional context
It looks like there is a problem with the dependency `bravado-core`.

### Notify maintainers
@Flakebi @zhaofengli

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[netali@satsuki:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.3, NixOS, 23.05 (Stoat), 23.05pre446447.1b1f50645af`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.12.0`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/213448
