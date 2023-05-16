From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python310Packages.django-hijack: 3.2.6 -> 3.3.0, build from source, rename from django_hijack
Date: Tue, 16 May 2023 15:47:57 +0000
Message-ID: <232255.c1549928493@nixpkgs.nixlore.dev>
In-Reply-To: <232255@nixpkgs.nixlore.dev>
References: <232255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232255#issuecomment-1549928493
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
django-hijack> Executing setuptoolsBuildPhase
django-hijack> total 67K
django-hijack> drwxr-xr-x   2 nixbld nixbld  24 May 16 15:47 .
django-hijack> drwxr-xr-x 326 nixbld nixbld 327 May 16 15:47 ..
django-hijack> lrwxrwxrwx   1 nixbld nixbld  18 May 16 15:47 acorn -> ../acorn/bin/acorn
django-hijack> lrwxrwxrwx   1 nixbld nixbld  32 May 16 15:47 autoprefixer -> ../autoprefixer/bin/autoprefixer
django-hijack> lrwxrwxrwx   1 nixbld nixbld  22 May 16 15:47 browserslist -> ../browserslist/cli.js
django-hijack> lrwxrwxrwx   1 nixbld nixbld  32 May 16 15:47 browserslist-lint -> ../update-browserslist-db/cli.js
django-hijack> lrwxrwxrwx   1 nixbld nixbld  20 May 16 15:47 cssesc -> ../cssesc/bin/cssesc
django-hijack> lrwxrwxrwx   1 nixbld nixbld  22 May 16 15:47 envinfo -> ../envinfo/dist/cli.js
django-hijack> lrwxrwxrwx   1 nixbld nixbld  23 May 16 15:47 eslint -> ../eslint/bin/eslint.js
django-hijack> lrwxrwxrwx   1 nixbld nixbld  31 May 16 15:47 import-local-fixture -> ../import-local/fixtures/cli.js
django-hijack> lrwxrwxrwx   1 nixbld nixbld  25 May 16 15:47 js-yaml -> ../js-yaml/bin/js-yaml.js
django-hijack> lrwxrwxrwx   1 nixbld nixbld  19 May 16 15:47 json5 -> ../json5/lib/cli.js
django-hijack> lrwxrwxrwx   1 nixbld nixbld  22 May 16 15:47 loose-envify -> ../loose-envify/cli.js
django-hijack> lrwxrwxrwx   1 nixbld nixbld  24 May 16 15:47 nanoid -> ../nanoid/bin/nanoid.cjs
django-hijack> lrwxrwxrwx   1 nixbld nixbld  22 May 16 15:47 resolve -> ../resolve/bin/resolve
django-hijack> lrwxrwxrwx   1 nixbld nixbld  16 May 16 15:47 rimraf -> ../rimraf/bin.js
django-hijack> lrwxrwxrwx   1 nixbld nixbld  15 May 16 15:47 sass -> ../sass/sass.js
django-hijack> lrwxrwxrwx   1 nixbld nixbld  23 May 16 15:47 semver -> ../semver/bin/semver.js
django-hijack> lrwxrwxrwx   1 nixbld nixbld  22 May 16 15:47 standard -> ../standard/bin/cmd.js
django-hijack> lrwxrwxrwx   1 nixbld nixbld  29 May 16 15:47 stylelint -> ../stylelint/bin/stylelint.js
django-hijack> lrwxrwxrwx   1 nixbld nixbld  20 May 16 15:47 terser -> ../terser/bin/terser
django-hijack> lrwxrwxrwx   1 nixbld nixbld  25 May 16 15:47 webpack -> ../webpack/bin/webpack.js
django-hijack> lrwxrwxrwx   1 nixbld nixbld  25 May 16 15:47 webpack-cli -> ../webpack-cli/bin/cli.js
django-hijack> lrwxrwxrwx   1 nixbld nixbld  18 May 16 15:47 which -> ../which/bin/which
django-hijack> /nix/store/a9nrh0jkfxcf4v1arm0v8cg491wpi6y9-python3.10-setuptools-67.4.0/lib/python3.10/site-packages/setuptools/config/setupcfg.py:520: SetuptoolsDeprecationWarning: The license_file parameter is deprecated, use license_files instead.
django-hijack>   warnings.warn(msg, warning_class)
django-hijack> /nix/store/a9nrh0jkfxcf4v1arm0v8cg491wpi6y9-python3.10-setuptools-67.4.0/lib/python3.10/site-packages/setuptools/__init__.py:85: _DeprecatedInstaller: setuptools.installer and fetch_build_eggs are deprecated. Requirements should be satisfied by a PEP 517 installer. If you are using pip, you can try `pip install --use-pep517`.
django-hijack>   dist.fetch_build_eggs(dist.setup_requires)
django-hijack> /nix/store/a9nrh0jkfxcf4v1arm0v8cg491wpi6y9-python3.10-setuptools-67.4.0/lib/python3.10/site-packages/setuptools/config/setupcfg.py:520: SetuptoolsDeprecationWarning: The license_file parameter is deprecated, use license_files instead.
django-hijack>   warnings.warn(msg, warning_class)
django-hijack> running bdist_wheel
django-hijack> running build
django-hijack> running build_py
django-hijack> creating build
django-hijack> creating build/lib
django-hijack> creating build/lib/hijack
django-hijack> copying hijack/conf.py -> build/lib/hijack
django-hijack> copying hijack/apps.py -> build/lib/hijack
django-hijack> copying hijack/__init__.py -> build/lib/hijack
django-hijack> copying hijack/middleware.py -> build/lib/hijack
django-hijack> copying hijack/signals.py -> build/lib/hijack
django-hijack> copying hijack/urls.py -> build/lib/hijack
django-hijack> copying hijack/permissions.py -> build/lib/hijack
django-hijack> copying hijack/views.py -> build/lib/hijack
django-hijack> running egg_info
django-hijack> creating django_hijack.egg-info
django-hijack> writing django_hijack.egg-info/PKG-INFO
django-hijack> writing dependency_links to django_hijack.egg-info/dependency_links.txt
django-hijack> writing requirements to django_hijack.egg-info/requires.txt
django-hijack> writing top-level names to django_hijack.egg-info/top_level.txt
django-hijack> writing manifest file 'django_hijack.egg-info/SOURCES.txt'
django-hijack> reading manifest file 'django_hijack.egg-info/SOURCES.txt'
django-hijack> reading manifest template 'MANIFEST.in'
django-hijack> no previously-included directories found matching '.github'
django-hijack> warning: no previously-included files found matching '.gitignore'
django-hijack> warning: no previously-included files found matching 'requirements.txt'
django-hijack> warning: no files found matching 'hijack/locale/*/LC_MESSAGES/django.mo'
django-hijack> warning: no files found matching 'hijack/static/hijack/hijack.min.*'
django-hijack> adding license file 'LICENSE'
django-hijack> writing manifest file 'django_hijack.egg-info/SOURCES.txt'
django-hijack> running compile_translations
django-hijack> running command: msgfmt -c -o hijack/locale/sk/LC_MESSAGES/django.mo hijack/locale/sk/LC_MESSAGES/django.po
django-hijack> running command: msgfmt -c -o hijack/locale/da/LC_MESSAGES/django.mo hijack/locale/da/LC_MESSAGES/django.po
django-hijack> running command: msgfmt -c -o hijack/locale/ja/LC_MESSAGES/django.mo hijack/locale/ja/LC_MESSAGES/django.po
django-hijack> running command: msgfmt -c -o hijack/locale/de/LC_MESSAGES/django.mo hijack/locale/de/LC_MESSAGES/django.po
django-hijack> running command: msgfmt -c -o hijack/locale/ru/LC_MESSAGES/django.mo hijack/locale/ru/LC_MESSAGES/django.po
django-hijack> running command: msgfmt -c -o hijack/locale/cs/LC_MESSAGES/django.mo hijack/locale/cs/LC_MESSAGES/django.po
django-hijack> running command: msgfmt -c -o hijack/locale/fr/LC_MESSAGES/django.mo hijack/locale/fr/LC_MESSAGES/django.po
django-hijack> running command: msgfmt -c -o hijack/locale/pt_BR/LC_MESSAGES/django.mo hijack/locale/pt_BR/LC_MESSAGES/django.po
django-hijack> running command: msgfmt -c -o hijack/locale/nl/LC_MESSAGES/django.mo hijack/locale/nl/LC_MESSAGES/django.po
django-hijack> running command: msgfmt -c -o hijack/locale/es/LC_MESSAGES/django.mo hijack/locale/es/LC_MESSAGES/django.po
django-hijack> running compile_scss
django-hijack> running command: npm ci
django-hijack> 
django-hijack> added 449 packages, and audited 450 packages in 5s
django-hijack> 
django-hijack> 99 packages are looking for funding
django-hijack>   run `npm fund` for details
django-hijack> 
django-hijack> found 0 vulnerabilities
django-hijack> running command: npm run build
django-hijack> 
django-hijack> > django-hijack@1.0.0 build
django-hijack> > webpack --mode=production
django-hijack> 
django-hijack> sh: line 1: /build/source/node_modules/.bin/webpack: cannot execute: required file not found
django-hijack> Traceback (most recent call last):
django-hijack>   File "/build/source/nix_run_setup", line 8, in <module>
django-hijack>     exec(compile(getattr(tokenize, 'open', open)(__file__).read().replace('\\r\\n', '\\n'), __file__, 'exec'))
django-hijack>   File "setup.py", line 74, in <module>
django-hijack>     setup(
django-hijack>   File "/nix/store/a9nrh0jkfxcf4v1arm0v8cg491wpi6y9-python3.10-setuptools-67.4.0/lib/python3.10/site-packages/setuptools/__init__.py", line 108, in setup
django-hijack>     return distutils.core.setup(**attrs)
django-hijack>   File "/nix/store/a9nrh0jkfxcf4v1arm0v8cg491wpi6y9-python3.10-setuptools-67.4.0/lib/python3.10/site-packages/setuptools/_distutils/core.py", line 185, in setup
django-hijack>     return run_commands(dist)
django-hijack>   File "/nix/store/a9nrh0jkfxcf4v1arm0v8cg491wpi6y9-python3.10-setuptools-67.4.0/lib/python3.10/site-packages/setuptools/_distutils/core.py", line 201, in run_commands
django-hijack>     dist.run_commands()
django-hijack>   File "/nix/store/a9nrh0jkfxcf4v1arm0v8cg491wpi6y9-python3.10-setuptools-67.4.0/lib/python3.10/site-packages/setuptools/_distutils/dist.py", line 969, in run_commands
django-hijack>     self.run_command(cmd)
django-hijack>   File "/nix/store/a9nrh0jkfxcf4v1arm0v8cg491wpi6y9-python3.10-setuptools-67.4.0/lib/python3.10/site-packages/setuptools/dist.py", line 1221, in run_command
django-hijack>     super().run_command(command)
django-hijack>   File "/nix/store/a9nrh0jkfxcf4v1arm0v8cg491wpi6y9-python3.10-setuptools-67.4.0/lib/python3.10/site-packages/setuptools/_distutils/dist.py", line 988, in run_command
django-hijack>     cmd_obj.run()
django-hijack>   File "/nix/store/ylz3xaryjhskfjbwc2p069zv9q2b3jj8-python3.10-wheel-0.38.4/lib/python3.10/site-packages/wheel/bdist_wheel.py", line 325, in run
django-hijack>     self.run_command("build")
django-hijack>   File "/nix/store/a9nrh0jkfxcf4v1arm0v8cg491wpi6y9-python3.10-setuptools-67.4.0/lib/python3.10/site-packages/setuptools/_distutils/cmd.py", line 318, in run_command
django-hijack>     self.distribution.run_command(command)
django-hijack>   File "/nix/store/a9nrh0jkfxcf4v1arm0v8cg491wpi6y9-python3.10-setuptools-67.4.0/lib/python3.10/site-packages/setuptools/dist.py", line 1221, in run_command
django-hijack>     super().run_command(command)
django-hijack>   File "/nix/store/a9nrh0jkfxcf4v1arm0v8cg491wpi6y9-python3.10-setuptools-67.4.0/lib/python3.10/site-packages/setuptools/_distutils/dist.py", line 988, in run_command
django-hijack>     cmd_obj.run()
django-hijack>   File "/nix/store/a9nrh0jkfxcf4v1arm0v8cg491wpi6y9-python3.10-setuptools-67.4.0/lib/python3.10/site-packages/setuptools/_distutils/command/build.py", line 131, in run
django-hijack>     self.run_command(cmd_name)
django-hijack>   File "/nix/store/a9nrh0jkfxcf4v1arm0v8cg491wpi6y9-python3.10-setuptools-67.4.0/lib/python3.10/site-packages/setuptools/_distutils/cmd.py", line 318, in run_command
django-hijack>     self.distribution.run_command(command)
django-hijack>   File "/nix/store/a9nrh0jkfxcf4v1arm0v8cg491wpi6y9-python3.10-setuptools-67.4.0/lib/python3.10/site-packages/setuptools/dist.py", line 1221, in run_command
django-hijack>     super().run_command(command)
django-hijack>   File "/nix/store/a9nrh0jkfxcf4v1arm0v8cg491wpi6y9-python3.10-setuptools-67.4.0/lib/python3.10/site-packages/setuptools/_distutils/dist.py", line 988, in run_command
django-hijack>     cmd_obj.run()
django-hijack>   File "setup.py", line 53, in run
django-hijack>     subprocess.check_call(
django-hijack>   File "/nix/store/95cxzy2hpizr23343b8bskl4yacf4b3l-python3-3.10.11/lib/python3.10/subprocess.py", line 369, in check_call
django-hijack>     raise CalledProcessError(retcode, cmd)
django-hijack> subprocess.CalledProcessError: Command '['npm', 'run', 'build']' returned non-zero exit status 127.
