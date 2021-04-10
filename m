From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.ptyprocess: fix stuck tests on darwin
Date: Sat, 10 Apr 2021 02:54:50 +0000
Message-ID: <118948.c817067301@nixpkgs.nixlore.dev>
In-Reply-To: <118948@nixpkgs.nixlore.dev>
References: <118948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118948#issuecomment-817067301
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 118948` at ec0e1f0e run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  168 packages marked as broken and skipped:

- agdaPackages.iowa-stdlib
- apostrophe
- aqemu
- awsebcli
- bareos
- bonfire
- cassandra_2_1
- cassandra_2_2
- couchdb
- gnome3.gnome-documents
- ...

  10484 packages skipped due to time constraints:

- DisnixWebService
- EBTKS
- Fabric (python38Packages.Fabric)
- R
- abcl
- acd-cli
- acousticbrainz-client
- actdiag (python38Packages.actdiag)
- adafruit-ampy
- adapta-gtk-theme
- ...

  29 packages built successfully:

- python38Packages.argon2_cffi
- python38Packages.betamax
- python38Packages.cachecontrol
- python38Packages.chardet
- python38Packages.factory_boy
- python38Packages.faker
- python38Packages.flask
- python38Packages.flask_sqlalchemy
- python38Packages.hypothesis
- python38Packages.isort
- python38Packages.pexpect
- python38Packages.poetry-core
- python38Packages.ptyprocess
- python38Packages.pytest-localserver
- python38Packages.pytest-timeout
- python38Packages.requests
- python38Packages.requests_download
- python38Packages.responses
- python38Packages.sphinx
- python38Packages.terminado
- python38Packages.validators
- python38Packages.virtualenv
- python38Packages.werkzeug
- python39Packages.ipython
- python39Packages.jupyter_core
- python39Packages.pexpect
- python39Packages.ptyprocess
- python39Packages.pytest-timeout
- python39Packages.terminado

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/ptyprocess/default.nix:24:3:
```
   |
24 |   meta = {
   |   ^
```
