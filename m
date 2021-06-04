From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] python3Packages.django: 2.2.22 -> 2.2.24
Date: Fri, 04 Jun 2021 12:18:30 +0000
Message-ID: <125652.c854661620@nixpkgs.nixlore.dev>
In-Reply-To: <125652@nixpkgs.nixlore.dev>
References: <125652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125652#issuecomment-854661620
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 125652` at 9b24c393 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages failed to build:

- prospector <https://gist.github.com/79499469c1ab66bef3a518f041d70399>
- python37Packages.django-sampledatahelper <https://gist.github.com/3b951acff6306fca3f978711999da548>
- python37Packages.django_pipeline <https://gist.github.com/71d73fd64949e05eef572fddd07b00ea>
- python38Packages.django-sampledatahelper <https://gist.github.com/07229b975744421cbcf60a492a8ec4e5>
- python38Packages.django_pipeline <https://gist.github.com/e045f65590e331963f945e649945e42a>

  165 packages built successfully:

- cura
- gns3-gui
- gns3-server
- mailman-web (python38Packages.mailman-web)
- mkdocs
- octoprint
- python37Packages.alerta-server
- python37Packages.channels
- python37Packages.channels-redis
- python37Packages.coreapi
- python37Packages.django (python37Packages.django_2_2 ,python37Packages.django_lts)
- python37Packages.django-allauth
- python37Packages.django-anymail
- python37Packages.django-auth-ldap
- python37Packages.django-cleanup
- python37Packages.django-configurations
- python37Packages.django-cors-headers
- python37Packages.django-csp
- python37Packages.django-discover-runner
- python37Packages.django-dynamic-preferences
- python37Packages.django-filter
- python37Packages.django-haystack
- python37Packages.django-ipware
- python37Packages.django-jinja
- python37Packages.django-logentry-admin
- python37Packages.django-mailman3
- python37Packages.django-maintenance-mode
- python37Packages.django-multiselectfield
- python37Packages.django-oauth-toolkit
- python37Packages.django-pglocks
- python37Packages.django-picklefield
- python37Packages.django-postgresql-netfields
- python37Packages.django-q
- python37Packages.django-ranged-response
- python37Packages.django-raster
- python37Packages.django-rest-auth
- python37Packages.django-sesame
- python37Packages.django-simple-captcha
- python37Packages.django-sites
- python37Packages.django-sr
- python37Packages.django-storages
- python37Packages.django-widget-tweaks
- python37Packages.django_appconf
- python37Packages.django_classytags
- python37Packages.django_colorful
- python37Packages.django_compat
- python37Packages.django_compressor
- python37Packages.django_contrib_comments
- python37Packages.django_environ
- python37Packages.django_extensions
- python37Packages.django_guardian
- python37Packages.django_hijack
- python37Packages.django_hijack_admin
- python37Packages.django_nose
- python37Packages.django_polymorphic
- python37Packages.django_redis
- python37Packages.django_reversion
- python37Packages.django_silk
- python37Packages.django_tagging
- python37Packages.django_taggit
- python37Packages.django_treebeard
- python37Packages.djangoql
- python37Packages.djangorestframework
- python37Packages.djangorestframework-jwt
- python37Packages.djangorestframework-simplejwt
- python37Packages.djmail
- python37Packages.drf-yasg
- python37Packages.easy-thumbnails
- python37Packages.filebrowser_safe
- python37Packages.google_cloud_error_reporting
- python37Packages.google_cloud_logging
- python37Packages.graphite-web
- python37Packages.hyperkitty
- python37Packages.libthumbor
- python37Packages.livereload
- python37Packages.mailman-web
- python37Packages.nplusone
- python37Packages.pelican
- python37Packages.postorius
- python37Packages.pyjade
- python37Packages.pylint-django
- python37Packages.pytest-django
- python37Packages.sentry-sdk
- python37Packages.suseapi
- python37Packages.typogrify
- python37Packages.waitress-django
- python38Packages.alerta-server
- python38Packages.channels
- python38Packages.channels-redis
- python38Packages.coreapi
- python38Packages.django (python38Packages.django_2_2 ,python38Packages.django_lts)
- python38Packages.django-allauth
- python38Packages.django-anymail
- python38Packages.django-auth-ldap
- python38Packages.django-cleanup
- python38Packages.django-configurations
- python38Packages.django-cors-headers
- python38Packages.django-csp
- python38Packages.django-discover-runner
- python38Packages.django-dynamic-preferences
- python38Packages.django-filter
- python38Packages.django-haystack
- python38Packages.django-ipware
- python38Packages.django-jinja
- python38Packages.django-logentry-admin
- python38Packages.django-mailman3
- python38Packages.django-maintenance-mode
- python38Packages.django-multiselectfield
- python38Packages.django-oauth-toolkit
- python38Packages.django-pglocks
- python38Packages.django-picklefield
- python38Packages.django-postgresql-netfields
- python38Packages.django-q
- python38Packages.django-ranged-response
- python38Packages.django-raster
- python38Packages.django-rest-auth
- python38Packages.django-sesame
- python38Packages.django-simple-captcha
- python38Packages.django-sites
- python38Packages.django-sr
- python38Packages.django-storages
- python38Packages.django-widget-tweaks
- python38Packages.django_appconf
- python38Packages.django_classytags
- python38Packages.django_colorful
- python38Packages.django_compat
- python38Packages.django_compressor
- python38Packages.django_contrib_comments
- python38Packages.django_environ
- python38Packages.django_extensions
- python38Packages.django_guardian
- python38Packages.django_hijack
- python38Packages.django_hijack_admin
- python38Packages.django_nose
- python38Packages.django_polymorphic
- python38Packages.django_redis
- python38Packages.django_reversion
- python38Packages.django_silk
- python38Packages.django_tagging
- python38Packages.django_taggit
- python38Packages.django_treebeard
- python38Packages.djangoql
- python38Packages.djangorestframework
- python38Packages.djangorestframework-jwt
- python38Packages.djangorestframework-simplejwt
- python38Packages.djmail
- python38Packages.drf-yasg
- python38Packages.easy-thumbnails
- python38Packages.filebrowser_safe
- python38Packages.google_cloud_error_reporting
- python38Packages.google_cloud_logging
- python38Packages.graphite-web
- python38Packages.hyperkitty
- python38Packages.libthumbor
- python38Packages.livereload
- python38Packages.nplusone
- python38Packages.pelican
- python38Packages.postorius
- python38Packages.pyjade
- python38Packages.pylint-django
- python38Packages.pytest-django
- python38Packages.sentry-sdk
- python38Packages.suseapi
- python38Packages.typogrify
- python38Packages.waitress-django

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/django/2.nix:33:0:
```
   |
33 |     description = "A high-level Python Web framework";
   | ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 125652` at 9b24c393 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages failed to build:

- prospector <https://gist.github.com/6a3832469df8d526f0183a3c537d6d44>
- python37Packages.django-sampledatahelper <https://gist.github.com/a0418daeddd23fce1b86805e79c039c3>
- python37Packages.django_pipeline <https://gist.github.com/6ee714cc0ccfac8154755fac211bb7f7>
- python38Packages.django-sampledatahelper <https://gist.github.com/589408711bb76dcb1ed9f1e967f310fb>
- python38Packages.django_pipeline <https://gist.github.com/0d6b5beb122651e4e9b9798fdd62404d>

  2 packages skipped due to time constraints:

- cura
- gns3-gui

  171 packages built successfully:

- buildbot (python38Packages.buildbot)
- buildbot-full (python38Packages.buildbot-full)
- buildbot-ui (python38Packages.buildbot-ui)
- gns3-server
- mailman-web (python38Packages.mailman-web)
- mkdocs
- octoprint
- python37Packages.alerta-server
- python37Packages.buildbot
- python37Packages.buildbot-full
- python37Packages.buildbot-ui
- python37Packages.channels
- python37Packages.channels-redis
- python37Packages.coreapi
- python37Packages.debugpy
- python37Packages.django (python37Packages.django_2_2 ,python37Packages.django_lts)
- python37Packages.django-allauth
- python37Packages.django-anymail
- python37Packages.django-auth-ldap
- python37Packages.django-cleanup
- python37Packages.django-configurations
- python37Packages.django-cors-headers
- python37Packages.django-csp
- python37Packages.django-discover-runner
- python37Packages.django-dynamic-preferences
- python37Packages.django-filter
- python37Packages.django-haystack
- python37Packages.django-ipware
- python37Packages.django-jinja
- python37Packages.django-logentry-admin
- python37Packages.django-mailman3
- python37Packages.django-maintenance-mode
- python37Packages.django-multiselectfield
- python37Packages.django-oauth-toolkit
- python37Packages.django-pglocks
- python37Packages.django-picklefield
- python37Packages.django-postgresql-netfields
- python37Packages.django-q
- python37Packages.django-ranged-response
- python37Packages.django-raster
- python37Packages.django-rest-auth
- python37Packages.django-sesame
- python37Packages.django-simple-captcha
- python37Packages.django-sites
- python37Packages.django-sr
- python37Packages.django-storages
- python37Packages.django-widget-tweaks
- python37Packages.django_appconf
- python37Packages.django_classytags
- python37Packages.django_colorful
- python37Packages.django_compat
- python37Packages.django_compressor
- python37Packages.django_contrib_comments
- python37Packages.django_environ
- python37Packages.django_extensions
- python37Packages.django_guardian
- python37Packages.django_hijack
- python37Packages.django_hijack_admin
- python37Packages.django_nose
- python37Packages.django_polymorphic
- python37Packages.django_redis
- python37Packages.django_reversion
- python37Packages.django_silk
- python37Packages.django_tagging
- python37Packages.django_taggit
- python37Packages.django_treebeard
- python37Packages.djangoql
- python37Packages.djangorestframework
- python37Packages.djangorestframework-jwt
- python37Packages.djangorestframework-simplejwt
- python37Packages.djmail
- python37Packages.drf-yasg
- python37Packages.easy-thumbnails
- python37Packages.filebrowser_safe
- python37Packages.google_cloud_error_reporting
- python37Packages.google_cloud_logging
- python37Packages.graphite-web
- python37Packages.hyperkitty
- python37Packages.libthumbor
- python37Packages.livereload
- python37Packages.mailman-web
- python37Packages.nplusone
- python37Packages.pelican
- python37Packages.postorius
- python37Packages.pyjade
- python37Packages.pylint-django
- python37Packages.pytest-django
- python37Packages.sentry-sdk
- python37Packages.suseapi
- python37Packages.typogrify
- python37Packages.waitress-django
- python38Packages.alerta-server
- python38Packages.channels
- python38Packages.channels-redis
- python38Packages.coreapi
- python38Packages.debugpy
- python38Packages.django (python38Packages.django_2_2 ,python38Packages.django_lts)
- python38Packages.django-allauth
- python38Packages.django-anymail
- python38Packages.django-auth-ldap
- python38Packages.django-cleanup
- python38Packages.django-configurations
- python38Packages.django-cors-headers
- python38Packages.django-csp
- python38Packages.django-discover-runner
- python38Packages.django-dynamic-preferences
- python38Packages.django-filter
- python38Packages.django-haystack
- python38Packages.django-ipware
- python38Packages.django-jinja
- python38Packages.django-logentry-admin
- python38Packages.django-mailman3
- python38Packages.django-maintenance-mode
- python38Packages.django-multiselectfield
- python38Packages.django-oauth-toolkit
- python38Packages.django-pglocks
- python38Packages.django-picklefield
- python38Packages.django-postgresql-netfields
- python38Packages.django-q
- python38Packages.django-ranged-response
- python38Packages.django-raster
- python38Packages.django-rest-auth
- python38Packages.django-sesame
- python38Packages.django-simple-captcha
- python38Packages.django-sites
- python38Packages.django-sr
- python38Packages.django-storages
- python38Packages.django-widget-tweaks
- python38Packages.django_appconf
- python38Packages.django_classytags
- python38Packages.django_colorful
- python38Packages.django_compat
- python38Packages.django_compressor
- python38Packages.django_contrib_comments
- python38Packages.django_environ
- python38Packages.django_extensions
- python38Packages.django_guardian
- python38Packages.django_hijack
- python38Packages.django_hijack_admin
- python38Packages.django_nose
- python38Packages.django_polymorphic
- python38Packages.django_redis
- python38Packages.django_reversion
- python38Packages.django_silk
- python38Packages.django_tagging
- python38Packages.django_taggit
- python38Packages.django_treebeard
- python38Packages.djangoql
- python38Packages.djangorestframework
- python38Packages.djangorestframework-jwt
- python38Packages.djangorestframework-simplejwt
- python38Packages.djmail
- python38Packages.drf-yasg
- python38Packages.easy-thumbnails
- python38Packages.filebrowser_safe
- python38Packages.google_cloud_error_reporting
- python38Packages.google_cloud_logging
- python38Packages.graphite-web
- python38Packages.hyperkitty
- python38Packages.libthumbor
- python38Packages.livereload
- python38Packages.nplusone
- python38Packages.pelican
- python38Packages.postorius
- python38Packages.pyjade
- python38Packages.pylint-django
- python38Packages.pytest-django
- python38Packages.sentry-sdk
- python38Packages.suseapi
- python38Packages.typogrify
- python38Packages.waitress-django

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/django/2.nix:33:0:
```
   |
33 |     description = "A high-level Python Web framework";
   | ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
