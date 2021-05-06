From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.django: fix CVE-2021-32052
Date: Thu, 06 May 2021 14:48:06 +0000
Message-ID: <121920.c833583502@nixpkgs.nixlore.dev>
In-Reply-To: <121920@nixpkgs.nixlore.dev>
References: <121920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121920#issuecomment-833583502
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121920` at 957371b7 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  737 packages marked as broken and skipped:

- adoptopenjdk-hotspot-bin-13
- adoptopenjdk-hotspot-bin-14
- adoptopenjdk-jre-hotspot-bin-13
- adoptopenjdk-jre-hotspot-bin-14
- agdaPackages.iowa-stdlib
- aldor
- ams-lv2
- amuleDaemon
- aqemu
- artyFX
- ...

  4 packages failed to build:

- python38Packages.django-sampledatahelper <https://gist.github.com/dc99e2c3239634a31677656783e4d3c4>
- python39Packages.django-sampledatahelper <https://gist.github.com/07cc5eebe54d7b0805ff8f7486c5d95c>
- python39Packages.graphite-web <https://gist.github.com/b6313b525778a44a07a236a0db4b4be5>
- python39Packages.sphinx-autobuild <https://gist.github.com/ad47753fe095c21b1f1e683a6d59f755>

  6298 packages skipped due to time constraints:

- AusweisApp2
- DisnixWebService
- Fabric (python38Packages.Fabric)
- MIDIVisualizer
- R
- SDL_Pango
- SDL_mixer
- abcl
- abcm2ps
- abiword
- ...

  157 packages built successfully:

- asciidoctor
- cargo
- gi-docgen
- git
- pango (gnome2.pango)
- graphviz
- lasem
- maturin
- mkdocs
- python38Packages.GitPython
- python38Packages.Quandl (python38Packages.quandl)
- python38Packages.arrow
- python38Packages.autobahn
- python38Packages.cfn-lint
- python38Packages.channels
- python38Packages.channels-redis
- python38Packages.coreapi
- python38Packages.cryptography
- python38Packages.daphne
- python38Packages.dateparser
- python38Packages.diskcache
- python38Packages.django (python38Packages.django_2)
- python38Packages.django-allauth
- python38Packages.django-anymail
- python38Packages.django-cacheops
- python38Packages.django-cleanup
- python38Packages.django-configurations
- python38Packages.django-cors-headers
- python38Packages.django-csp
- python38Packages.django-discover-runner
- python38Packages.django-filter
- python38Packages.django-haystack
- python38Packages.django-ipware
- python38Packages.django-logentry-admin
- python38Packages.django-mailman3
- python38Packages.django-pglocks
- python38Packages.django-picklefield
- python38Packages.django-postgresql-netfields
- python38Packages.django-q
- python38Packages.django-ranged-response
- python38Packages.django-rest-auth
- python38Packages.django-sesame
- python38Packages.django-sites
- python38Packages.django-sr
- python38Packages.django-widget-tweaks
- python38Packages.django_3
- python38Packages.django_appconf
- python38Packages.django_classytags
- python38Packages.django_compat
- python38Packages.django_compressor
- python38Packages.django_nose
- python38Packages.django_reversion
- python38Packages.djangoql
- python38Packages.djangorestframework
- python38Packages.djangorestframework-simplejwt
- python38Packages.docker
- python38Packages.factory_boy
- python38Packages.google-api-core
- python38Packages.google-auth
- python38Packages.google-cloud-core
- python38Packages.google-cloud-testutils
- python38Packages.httplib2
- python38Packages.httpretty
- python38Packages.jeepney
- python38Packages.jsonfield
- python38Packages.keyring
- python38Packages.libthumbor
- python38Packages.livereload
- python38Packages.mailmanclient
- python38Packages.oauth2client
- python38Packages.oauthlib
- python38Packages.paramiko
- python38Packages.poetry
- python38Packages.pydot
- python38Packages.pyjwt
- python38Packages.pyopenssl
- python38Packages.pypugjs
- python38Packages.pytest-django
- python38Packages.pytest-randomly
- python38Packages.python-jose
- python38Packages.requests-toolbelt (python38Packages.requests_toolbelt)
- python38Packages.requests_oauthlib
- python38Packages.rich
- python38Packages.secretstorage
- python38Packages.service-identity
- python38Packages.sshpubkeys
- python38Packages.suseapi
- python38Packages.tld
- python38Packages.tqdm
- python38Packages.trio
- python38Packages.trustme
- python38Packages.twine
- python38Packages.typogrify
- python38Packages.wasmer
- python39Packages.GitPython
- python39Packages.arrow
- python39Packages.cfn-lint
- python39Packages.coreapi
- python39Packages.cryptography
- python39Packages.dateparser
- python39Packages.diskcache
- python39Packages.django (python39Packages.django_2)
- python39Packages.django-allauth
- python39Packages.django-anymail
- python39Packages.django-cacheops
- python39Packages.django-cleanup
- python39Packages.django-discover-runner
- python39Packages.django-dynamic-preferences
- python39Packages.django-filter
- python39Packages.django-haystack
- python39Packages.django-ipware
- python39Packages.django-jinja
- python39Packages.django-mailman3
- python39Packages.django-multiselectfield
- python39Packages.django-oauth-toolkit
- python39Packages.django-picklefield
- python39Packages.django-q
- python39Packages.django-rest-auth
- python39Packages.django-sesame
- python39Packages.django-sr
- python39Packages.django-storages
- python39Packages.django_3
- python39Packages.django_appconf
- python39Packages.django_colorful
- python39Packages.django_compat
- python39Packages.django_compressor
- python39Packages.django_contrib_comments
- python39Packages.django_environ
- python39Packages.django_nose
- python39Packages.django_tagging
- python39Packages.django_taggit
- python39Packages.django_treebeard
- python39Packages.djangorestframework
- python39Packages.djangorestframework-simplejwt
- python39Packages.docker
- python39Packages.drf-nested-routers
- python39Packages.drf-yasg
- python39Packages.factory_boy
- python39Packages.httplib2
- python39Packages.httpretty
- python39Packages.jsonfield
- python39Packages.libthumbor
- python39Packages.livereload
- python39Packages.mailmanclient
- python39Packages.oauthlib
- python39Packages.paramiko
- python39Packages.postorius
- python39Packages.pydot
- python39Packages.pyjwt
- python39Packages.pytest-django
- python39Packages.pytest-randomly
- python39Packages.python-jose
- python39Packages.requests_oauthlib
- python39Packages.sshpubkeys
- python39Packages.suseapi
- python39Packages.typogrify
- python39Packages.wasmer

  2 suggestions:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/django/3.nix:43:0:
```
   |
43 |     description = "A high-level Python Web framework";
   | ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/django/2.nix:33:0:
```
   |
33 |     description = "A high-level Python Web framework";
   | ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.

--------

Result of `nixpkgs-review pr 121920` at 957371b7 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  657 packages marked as broken and skipped:

- adobe-reader
- adoptopenjdk-hotspot-bin-13
- adoptopenjdk-hotspot-bin-14
- adoptopenjdk-jre-hotspot-bin-13
- adoptopenjdk-jre-hotspot-bin-14
- adoptopenjdk-jre-openj9-bin-13
- adoptopenjdk-jre-openj9-bin-14
- adoptopenjdk-openj9-bin-13
- adoptopenjdk-openj9-bin-14
- agdaPackages.iowa-stdlib
- ...

  2 packages failed to build:

- python38Packages.djangorestframework-jwt <https://gist.github.com/21d1e14039a6686bc386351af591d467>
- python39Packages.djangorestframework-jwt <https://gist.github.com/663d9e34f31a82c59f5c95b83ab3b79f>

  7300 packages skipped due to time constraints:

- AusweisApp2
- DisnixWebService
- Fabric (python38Packages.Fabric)
- MIDIVisualizer
- OSCAR
- R
- SDL_Pango
- SDL_mixer
- Sylk
- _1password-gui
- ...

  152 packages built successfully:

- asciidoctor
- buildbot-worker (python38Packages.buildbot-worker)
- cargo
- djvulibre
- gi-docgen
- git
- pango (gnome2.pango)
- librsvg (gnome3.librsvg)
- graphviz
- lasem
- python38Packages.GitPython
- python38Packages.Quandl (python38Packages.quandl)
- python38Packages.arrow
- python38Packages.autobahn
- python38Packages.cfn-lint
- python38Packages.cryptography
- python38Packages.dateparser
- python38Packages.diskcache
- python38Packages.django (python38Packages.django_2)
- python38Packages.django-allauth
- python38Packages.django-cleanup
- python38Packages.django-cors-headers
- python38Packages.django-dynamic-preferences
- python38Packages.django-filter
- python38Packages.django-haystack
- python38Packages.django-ipware
- python38Packages.django-jinja
- python38Packages.django-mailman3
- python38Packages.django-multiselectfield
- python38Packages.django-picklefield
- python38Packages.django-postgresql-netfields
- python38Packages.django-q
- python38Packages.django-storages
- python38Packages.django_3
- python38Packages.django_appconf
- python38Packages.django_colorful
- python38Packages.django_compat
- python38Packages.django_compressor
- python38Packages.django_environ
- python38Packages.django_nose
- python38Packages.django_redis
- python38Packages.django_taggit
- python38Packages.django_treebeard
- python38Packages.djangoql
- python38Packages.djangorestframework
- python38Packages.djangorestframework-simplejwt
- python38Packages.docker
- python38Packages.easy-thumbnails
- python38Packages.factory_boy
- python38Packages.filebrowser_safe
- python38Packages.google-api-core
- python38Packages.google-auth
- python38Packages.google-cloud-core
- python38Packages.google-cloud-error-reporting
- python38Packages.google-cloud-logging
- python38Packages.google-cloud-testutils
- python38Packages.httplib2
- python38Packages.httpretty
- python38Packages.libthumbor
- python38Packages.mailmanclient
- python38Packages.nplusone
- python38Packages.oauth2client
- python38Packages.oauthlib
- python38Packages.paramiko
- python38Packages.pydot
- python38Packages.pyjwt
- python38Packages.pyopenssl
- python38Packages.pypugjs
- python38Packages.pytest-django
- python38Packages.pytest-factoryboy
- python38Packages.pytest-fixture-config
- python38Packages.pytest-randomly
- python38Packages.pytest-shutil
- python38Packages.pytest-virtualenv
- python38Packages.python-jose
- python38Packages.requests_oauthlib
- python38Packages.service-identity
- python38Packages.setuptools-git
- python38Packages.setuptoolsTrial
- python38Packages.sshpubkeys
- python38Packages.tld
- python38Packages.treq
- python38Packages.txrequests
- python38Packages.typogrify
- python38Packages.waitress-django
- python39Packages.GitPython
- python39Packages.arrow
- python39Packages.autobahn
- python39Packages.channels
- python39Packages.channels-redis
- python39Packages.coreapi
- python39Packages.cryptography
- python39Packages.daphne
- python39Packages.dateparser
- python39Packages.django (python39Packages.django_2)
- python39Packages.django-allauth
- python39Packages.django-anymail
- python39Packages.django-cacheops
- python39Packages.django-cors-headers
- python39Packages.django-csp
- python39Packages.django-discover-runner
- python39Packages.django-dynamic-preferences
- python39Packages.django-filter
- python39Packages.django-haystack
- python39Packages.django-ipware
- python39Packages.django-logentry-admin
- python39Packages.django-mailman3
- python39Packages.django-pglocks
- python39Packages.django-picklefield
- python39Packages.django-q
- python39Packages.django-rest-auth
- python39Packages.django-sites
- python39Packages.django-sr
- python39Packages.django-storages
- python39Packages.django_3
- python39Packages.django_appconf
- python39Packages.django_classytags
- python39Packages.django_colorful
- python39Packages.django_compat
- python39Packages.django_compressor
- python39Packages.django_contrib_comments
- python39Packages.django_environ
- python39Packages.django_nose
- python39Packages.django_reversion
- python39Packages.django_taggit
- python39Packages.django_treebeard
- python39Packages.djangoql
- python39Packages.djangorestframework
- python39Packages.djangorestframework-simplejwt
- python39Packages.drf-nested-routers
- python39Packages.drf-yasg
- python39Packages.easy-thumbnails
- python39Packages.factory_boy
- python39Packages.httplib2
- python39Packages.httpretty
- python39Packages.libthumbor
- python39Packages.livereload
- python39Packages.mailmanclient
- python39Packages.oauthlib
- python39Packages.postorius
- python39Packages.pydot
- python39Packages.pyjwt
- python39Packages.pyopenssl
- python39Packages.pytest-django
- python39Packages.pytest-randomly
- python39Packages.requests_oauthlib
- python39Packages.service-identity
- python39Packages.suseapi
- python39Packages.typogrify
- python39Packages.waitress-django
- rust-cbindgen
- tesseract (tesseract3)

  2 suggestions:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/django/2.nix:33:0:
```
   |
33 |     description = "A high-level Python Web framework";
   | ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/django/3.nix:43:0:
```
   |
43 |     description = "A high-level Python Web framework";
   | ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.
