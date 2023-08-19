From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python310Packages.zope-i18nmessageid: 5.1.1 -> 6.0.1; rename
Date: Sat, 19 Aug 2023 01:12:19 +0000
Message-ID: <246044.c1684630110@nixpkgs.nixlore.dev>
In-Reply-To: <246044@nixpkgs.nixlore.dev>
References: <246044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246044#issuecomment-1684630110
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 246044` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages marked as broken and skipped:

- devpi-client
- devpi-client.dist
- devpi-server
- devpi-server.dist
- python310Packages.pyramid_beaker
- python310Packages.pyramid_beaker.dist
- python311Packages.pyramid_beaker
- python311Packages.pyramid_beaker.dist

  2 packages failed to build:

- privacyidea
- privacyidea.dist

  220 packages built:

- apache-airflow
- apache-airflow.dist
- awslimitchecker
- awslimitchecker.dist
- backblaze-b2
- backblaze-b2.dist
- buildbot
- buildbot-full
- buildbot-ui
- buildbot.dist
- bump2version
- bump2version.dist
- certbot (python310Packages.certbot)
- certbot-full
- certbot.dist (python310Packages.certbot.dist)
- check-esxi-hardware
- deja-dup
- duplicity
- duplicity.dist
- duply
- fusesoc
- fusesoc.dist
- giara
- home-assistant-component-tests.google
- home-assistant-component-tests.local_calendar
- home-assistant-component-tests.openerz
- home-assistant-component-tests.rainbird
- home-assistant-component-tests.reddit
- mailman
- mailman-hyperkitty
- mailman-hyperkitty.dist
- mailman.dist
- pdb2pqr (python310Packages.pdb2pqr)
- pdb2pqr.dist (python310Packages.pdb2pqr.dist)
- python310Packages.aiohttp-apispec
- python310Packages.aiohttp-apispec.dist
- python310Packages.b2sdk
- python310Packages.b2sdk.dist
- python310Packages.certbot-dns-cloudflare
- python310Packages.certbot-dns-cloudflare.dist
- python310Packages.certbot-dns-google
- python310Packages.certbot-dns-google.dist
- python310Packages.certbot-dns-inwx
- python310Packages.certbot-dns-inwx.dist
- python310Packages.certbot-dns-rfc2136
- python310Packages.certbot-dns-rfc2136.dist
- python310Packages.certbot-dns-route53
- python310Packages.certbot-dns-route53.dist
- python310Packages.connexion
- python310Packages.connexion.dist
- python310Packages.cornice
- python310Packages.cornice.dist
- python310Packages.cypherpunkpay
- python310Packages.cypherpunkpay.dist
- python310Packages.deform
- python310Packages.deform.dist
- python310Packages.django-simple-captcha
- python310Packages.django-simple-captcha.dist
- python310Packages.gcal-sync
- python310Packages.gcal-sync.dist
- python310Packages.ical
- python310Packages.ical.dist
- python310Packages.logfury
- python310Packages.logfury.dist
- python310Packages.okonomiyaki
- python310Packages.okonomiyaki.dist
- python310Packages.openerz-api
- python310Packages.openerz-api.dist
- python310Packages.praw
- python310Packages.praw.dist
- python310Packages.prawcore
- python310Packages.prawcore.dist
- python310Packages.pykwalify
- python310Packages.pykwalify.dist
- python310Packages.pypugjs
- python310Packages.pypugjs.dist
- python310Packages.pyrainbird
- python310Packages.pyrainbird.dist
- python310Packages.pyramid
- python310Packages.pyramid-jinja2
- python310Packages.pyramid-jinja2.dist
- python310Packages.pyramid.dist
- python310Packages.pyramid_chameleon
- python310Packages.pyramid_chameleon.dist
- python310Packages.pyramid_exclog
- python310Packages.pyramid_exclog.dist
- python310Packages.pyramid_mako
- python310Packages.pyramid_mako.dist
- python310Packages.pyramid_multiauth
- python310Packages.pyramid_multiauth.dist
- python310Packages.pytest-golden
- python310Packages.pytest-golden.dist
- python310Packages.pywbem
- python310Packages.pywbem.dist
- python310Packages.scrapy
- python310Packages.scrapy-deltafetch
- python310Packages.scrapy-deltafetch.dist
- python310Packages.scrapy-fake-useragent
- python310Packages.scrapy-fake-useragent.dist
- python310Packages.scrapy-splash
- python310Packages.scrapy-splash.dist
- python310Packages.scrapy.dist
- python310Packages.simplesat
- python310Packages.simplesat.dist
- python310Packages.slack-bolt
- python310Packages.slack-bolt.dist
- python310Packages.sopel
- python310Packages.sopel.dist
- python310Packages.testfixtures
- python310Packages.testfixtures.dist
- python310Packages.webargs
- python310Packages.webargs.dist
- python310Packages.west
- python310Packages.west.dist
- python310Packages.zope-component
- python310Packages.zope-component.dist
- python310Packages.zope-i18nmessageid
- python310Packages.zope-i18nmessageid.dist
- python310Packages.zope_configuration
- python310Packages.zope_configuration.dist
- python310Packages.zope_lifecycleevent
- python310Packages.zope_lifecycleevent.dist
- python310Packages.zope_size
- python310Packages.zope_size.dist
- python311Packages.aiohttp-apispec
- python311Packages.aiohttp-apispec.dist
- python311Packages.b2sdk
- python311Packages.b2sdk.dist
- python311Packages.certbot
- python311Packages.certbot-dns-cloudflare
- python311Packages.certbot-dns-cloudflare.dist
- python311Packages.certbot-dns-google
- python311Packages.certbot-dns-google.dist
- python311Packages.certbot-dns-inwx
- python311Packages.certbot-dns-inwx.dist
- python311Packages.certbot-dns-rfc2136
- python311Packages.certbot-dns-rfc2136.dist
- python311Packages.certbot-dns-route53
- python311Packages.certbot-dns-route53.dist
- python311Packages.certbot.dist
- python311Packages.connexion
- python311Packages.connexion.dist
- python311Packages.cornice
- python311Packages.cornice.dist
- python311Packages.cypherpunkpay
- python311Packages.cypherpunkpay.dist
- python311Packages.deform
- python311Packages.deform.dist
- python311Packages.django-simple-captcha
- python311Packages.django-simple-captcha.dist
- python311Packages.gcal-sync
- python311Packages.gcal-sync.dist
- python311Packages.ical
- python311Packages.ical.dist
- python311Packages.logfury
- python311Packages.logfury.dist
- python311Packages.okonomiyaki
- python311Packages.okonomiyaki.dist
- python311Packages.openerz-api
- python311Packages.openerz-api.dist
- python311Packages.pdb2pqr
- python311Packages.pdb2pqr.dist
- python311Packages.praw
- python311Packages.praw.dist
- python311Packages.prawcore
- python311Packages.prawcore.dist
- python311Packages.pykwalify
- python311Packages.pykwalify.dist
- python311Packages.pypugjs
- python311Packages.pypugjs.dist
- python311Packages.pyrainbird
- python311Packages.pyrainbird.dist
- python311Packages.pyramid
- python311Packages.pyramid-jinja2
- python311Packages.pyramid-jinja2.dist
- python311Packages.pyramid.dist
- python311Packages.pyramid_chameleon
- python311Packages.pyramid_chameleon.dist
- python311Packages.pyramid_exclog
- python311Packages.pyramid_exclog.dist
- python311Packages.pyramid_mako
- python311Packages.pyramid_mako.dist
- python311Packages.pyramid_multiauth
- python311Packages.pyramid_multiauth.dist
- python311Packages.pytest-golden
- python311Packages.pytest-golden.dist
- python311Packages.pywbem
- python311Packages.pywbem.dist
- python311Packages.scrapy
- python311Packages.scrapy-deltafetch
- python311Packages.scrapy-deltafetch.dist
- python311Packages.scrapy-fake-useragent
- python311Packages.scrapy-fake-useragent.dist
- python311Packages.scrapy-splash
- python311Packages.scrapy-splash.dist
- python311Packages.scrapy.dist
- python311Packages.simplesat
- python311Packages.simplesat.dist
- python311Packages.sopel
- python311Packages.sopel.dist
- python311Packages.testfixtures
- python311Packages.testfixtures.dist
- python311Packages.webargs
- python311Packages.webargs.dist
- python311Packages.west
- python311Packages.west.dist
- python311Packages.zope-component
- python311Packages.zope-component.dist
- python311Packages.zope-i18nmessageid
- python311Packages.zope-i18nmessageid.dist
- python311Packages.zope_configuration
- python311Packages.zope_configuration.dist
- python311Packages.zope_lifecycleevent
- python311Packages.zope_lifecycleevent.dist
- python311Packages.zope_size
- python311Packages.zope_size.dist
- seahub
- tribler
- visidata
- visidata.dist
```
error: builder for '/nix/store/dzs66p45ls7pivh7jb3wr58vkl18agp7-python3.10-factory-boy-3.3.0.drv' failed with exit code 2;
       last 10 log lines:
       > tests/test_using.py:107
       >   /build/factory_boy-3.3.0/tests/test_using.py:107: PytestCollectionWarning: cannot collect test class 'TestModel' because it has a __init__ constructor (from: tests/test_using.py)
       >     class TestModel(FakeModel):
       >
       > -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
       > =========================== short test summary info ============================
       > ERROR tests/test_alchemy.py
       > !!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
       > ================== 2 deselected, 5 warnings, 1 error in 1.11s ==================
       > /nix/store/rk3g4mxrs84bv1vanqnzpdkhm73ksr0z-stdenv-linux/setup: line 1596: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix-store -l /nix/store/dzs66p45ls7pivh7jb3wr58vkl18agp7-python3.10-factory-boy-3.3.0.drv'.
error: 1 dependencies of derivation '/nix/store/c8zhrsmp1gyjmavvb9b768sjiwsl4wrr-python3.10-pytest-randomly-3.13.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/5zdlh3dynawcy45m9pgwgqysa9j9450d-python3.10-httplib2-0.21.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/3jnwkr6ag5lkbnnyjqi3gl1cryqjqy4b-python3.10-oauth2client-4.1.3.drv' failed to build
error: 1 dependencies of derivation '/nix/store/wicwkmnvxy06knvj11bkkg19hd68xz72-python3.10-google-auth-2.21.0.drv' failed to build
error: 2 dependencies of derivation '/nix/store/993czsbc26a858gdwadjp2hzqkbr30md-python3.10-privacyIDEA-3.8.1.drv' failed to build
```
