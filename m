From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.httplib2: disable test_timeout_subsequent on darwin
Date: Fri, 23 Apr 2021 14:38:04 +0000
Message-ID: <120343.c825703880@nixpkgs.nixlore.dev>
In-Reply-To: <120343@nixpkgs.nixlore.dev>
References: <120343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120343#issuecomment-825703880
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120343` at 21294b47 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  45 packages marked as broken and skipped:

- bonfire
- python38Packages.arviz
- python38Packages.dm-sonnet
- python38Packages.graph_nets
- python38Packages.optuna
- python38Packages.pymc3
- python38Packages.rl-coach
- python38Packages.shap
- python38Packages.skorch
- python38Packages.tensorflow-probability
- ...

  2 packages failed to build:

- python38Packages.oauthenticator <https://gist.github.com/12d36fdd53b98e5216e7ed505c2da04a>
- python39Packages.oauthenticator <https://gist.github.com/07b2283b60c612daffc861421292a566>

  535 packages skipped due to time constraints:

- aiodnsbrute
- apache-airflow
- appdaemon
- azure-cli
- backblaze-b2
- cabal2nix
- check-esxi-hardware
- check_systemd
- checkov
- cmake-language-server
- ...

  93 packages built successfully:

- ansible (ansible_2_10)
- ansible-lint (python38Packages.ansible-lint)
- ansible_2_8
- ansible_2_9 (python38Packages.ansible)
- beancount (python38Packages.beancount)
- breezy (python38Packages.breezy)
- calcurse
- cloud-init
- gcalcli
- google-compute-engine (python38Packages.google-compute-engine)
- kargo
- lieer
- openshot-qt
- python38Packages.Quandl (python38Packages.quandl)
- python38Packages.ansible-kernel
- python38Packages.ansible-runner
- python38Packages.boto
- python38Packages.django-mailman3
- python38Packages.drivelib
- python38Packages.enrich
- python38Packages.fixerio
- python38Packages.goobook
- python38Packages.google-api-core
- python38Packages.google-api-python-client
- python38Packages.google-auth
- python38Packages.google-auth-httplib2
- python38Packages.google-auth-oauthlib
- python38Packages.httplib2
- python38Packages.httpretty
- python38Packages.launchpadlib
- python38Packages.lazr-restfulclient
- python38Packages.mailmanclient
- python38Packages.msrest
- python38Packages.msrestazure
- python38Packages.oauth2
- python38Packages.oauth2client
- python38Packages.poetry
- python38Packages.pydrive
- python38Packages.pymfy
- python38Packages.pysnow
- python38Packages.pytest-ansible
- python38Packages.python-daemon
- python38Packages.python-pipedrive
- python38Packages.pywbem
- python38Packages.rich
- python38Packages.suseapi
- python38Packages.tqdm
- python38Packages.twine
- python38Packages.weboob
- python38Packages.woob
- python38Packages.wsgi-intercept
- python39Packages.Quandl (python39Packages.quandl)
- python39Packages.ansible
- python39Packages.ansible-kernel
- python39Packages.ansible-lint
- python39Packages.ansible-runner
- python39Packages.beancount
- python39Packages.breezy
- python39Packages.django-mailman3
- python39Packages.drivelib
- python39Packages.enrich
- python39Packages.fixerio
- python39Packages.goobook
- python39Packages.google-api-core
- python39Packages.google-api-python-client
- python39Packages.google-auth
- python39Packages.google-auth-httplib2
- python39Packages.google-auth-oauthlib
- python39Packages.httplib2
- python39Packages.httpretty
- python39Packages.launchpadlib
- python39Packages.lazr-restfulclient
- python39Packages.mailmanclient
- python39Packages.msrest
- python39Packages.msrestazure
- python39Packages.oauth2
- python39Packages.oauth2client
- python39Packages.poetry
- python39Packages.pydrive
- python39Packages.pymfy
- python39Packages.pysnow
- python39Packages.pytest-ansible
- python39Packages.python-daemon
- python39Packages.python-pipedrive
- python39Packages.pywbem
- python39Packages.rich
- python39Packages.suseapi
- python39Packages.tqdm
- python39Packages.twine
- python39Packages.weboob
- python39Packages.woob
- python39Packages.wsgi-intercept
- sonota

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.

--------

Result of `nixpkgs-review pr 120343` at 21294b47 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  56 packages marked as broken and skipped:

- bonfire
- python38Packages.arviz
- python38Packages.datashader
- python38Packages.dm-sonnet
- python38Packages.graph_nets
- python38Packages.ignite
- python38Packages.optuna
- python38Packages.pymc3
- python38Packages.pytorchWithCuda
- python38Packages.rl-coach
- ...

  2 packages failed to build:

- python38Packages.oauthenticator <https://gist.github.com/9e73d44f060b52214520f159a376b39b>
- python39Packages.oauthenticator <https://gist.github.com/c063e52f92a388dcccdf0033067843e3>

  522 packages skipped due to time constraints:

- aiodnsbrute
- apache-airflow
- appdaemon
- azure-cli
- backblaze-b2
- cabal2nix
- check-esxi-hardware
- check_systemd
- checkov
- cmake-language-server
- ...

  92 packages built successfully:

- ansible (ansible_2_10)
- ansible-lint (python38Packages.ansible-lint)
- ansible_2_8
- ansible_2_9 (python38Packages.ansible)
- beancount (python38Packages.beancount)
- breezy (python38Packages.breezy)
- calcurse
- cloud-init
- gcalcli
- kargo
- lieer
- openshot-qt
- python38Packages.Quandl (python38Packages.quandl)
- python38Packages.ansible-kernel
- python38Packages.ansible-runner
- python38Packages.boto
- python38Packages.django-mailman3
- python38Packages.drivelib
- python38Packages.enrich
- python38Packages.fixerio
- python38Packages.goobook
- python38Packages.google-api-core
- python38Packages.google-api-python-client
- python38Packages.google-auth
- python38Packages.google-auth-httplib2
- python38Packages.google-auth-oauthlib
- python38Packages.httplib2
- python38Packages.httpretty
- python38Packages.launchpadlib
- python38Packages.lazr-restfulclient
- python38Packages.mailmanclient
- python38Packages.msrest
- python38Packages.msrestazure
- python38Packages.oauth2
- python38Packages.oauth2client
- python38Packages.poetry
- python38Packages.pydrive
- python38Packages.pymfy
- python38Packages.pysnow
- python38Packages.pytest-ansible
- python38Packages.python-daemon
- python38Packages.python-pipedrive
- python38Packages.pywbem
- python38Packages.rich
- python38Packages.suseapi
- python38Packages.tqdm
- python38Packages.twine
- python38Packages.weboob
- python38Packages.woob
- python38Packages.wsgi-intercept
- python39Packages.Quandl (python39Packages.quandl)
- python39Packages.ansible
- python39Packages.ansible-kernel
- python39Packages.ansible-lint
- python39Packages.ansible-runner
- python39Packages.beancount
- python39Packages.breezy
- python39Packages.django-mailman3
- python39Packages.drivelib
- python39Packages.enrich
- python39Packages.fixerio
- python39Packages.goobook
- python39Packages.google-api-core
- python39Packages.google-api-python-client
- python39Packages.google-auth
- python39Packages.google-auth-httplib2
- python39Packages.google-auth-oauthlib
- python39Packages.httplib2
- python39Packages.httpretty
- python39Packages.launchpadlib
- python39Packages.lazr-restfulclient
- python39Packages.mailmanclient
- python39Packages.msrest
- python39Packages.msrestazure
- python39Packages.oauth2
- python39Packages.oauth2client
- python39Packages.poetry
- python39Packages.pydrive
- python39Packages.pymfy
- python39Packages.pysnow
- python39Packages.pytest-ansible
- python39Packages.python-daemon
- python39Packages.python-pipedrive
- python39Packages.pywbem
- python39Packages.rich
- python39Packages.suseapi
- python39Packages.tqdm
- python39Packages.twine
- python39Packages.weboob
- python39Packages.woob
- python39Packages.wsgi-intercept
- sonota

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.
