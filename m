From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.cmarkgfm: 0.5.2 -> 0.5.3
Date: Mon, 22 Mar 2021 20:34:17 +0000
Message-ID: <116308.c804375356@nixpkgs.nixlore.dev>
In-Reply-To: <116308@nixpkgs.nixlore.dev>
References: <116308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116308#issuecomment-804375356
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 116308` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  12 packages failed to build and already failed to build on hydra master:

- apache-airflow: log was empty
- mnemosyne: log was empty
- python38Packages.apispec: log was empty
- python38Packages.flask-appbuilder: log was empty
- python38Packages.prance: log was empty
- python38Packages.restview: log was empty
- python38Packages.toggl-cli: log was empty
- python39Packages.apispec: log was empty
- python39Packages.flask-appbuilder: log was empty
- python39Packages.prance: log was empty
- python39Packages.restview: log was empty
- python39Packages.toggl-cli: log was empty

54 packages built:

- azure-cli
- check_systemd
- evdevremapkeys
- hwi (python38Packages.hwi)
- keepkey_agent (python38Packages.keepkey_agent)
- ledger_agent (python38Packages.ledger_agent)
- luigi
- mailman-web (python38Packages.mailman-web)
- python38Packages.ansible-kernel
- python38Packages.ansible-runner
- python38Packages.bitbox02
- python38Packages.cmarkgfm
- python38Packages.gtts
- python38Packages.jupyter-repo2docker
- python38Packages.labelbox
- python38Packages.libagent
- python38Packages.nagiosplugin
- python38Packages.ndjson
- python38Packages.pkutils
- python38Packages.plugwise
- python38Packages.postorius
- python38Packages.pygogo
- python38Packages.python-daemon
- python38Packages.readme
- python38Packages.readme_renderer
- python38Packages.salmon-mail
- python38Packages.semver
- trezor_agent (python38Packages.trezor_agent)
- python39Packages.ansible-kernel
- python39Packages.ansible-runner
- python39Packages.bitbox02
- python39Packages.cmarkgfm
- python39Packages.gtts
- python39Packages.hwi
- python39Packages.jupyter-repo2docker
- python39Packages.keepkey_agent
- python39Packages.labelbox
- python39Packages.ledger_agent
- python39Packages.libagent
- python39Packages.mailman-web
- python39Packages.nagiosplugin
- python39Packages.ndjson
- python39Packages.pkutils
- python39Packages.plugwise
- python39Packages.postorius
- python39Packages.pygogo
- python39Packages.python-daemon
- python39Packages.readme
- python39Packages.readme_renderer
- python39Packages.salmon-mail
- python39Packages.semver
- python39Packages.trezor_agent
- sublime-music
- terraform-compliance

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

azure-cli:

warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'cryptography>=2.3.1,<3.0.0' doesn't match anything in file 'setup.py'
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
