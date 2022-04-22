From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.sentry-sdk: disable tests
Date: Fri, 22 Apr 2022 08:40:16 +0000
Message-ID: <169414.c1106196419@nixpkgs.nixlore.dev>
In-Reply-To: <169414@nixpkgs.nixlore.dev>
References: <169414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169414#issuecomment-1106196419
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 169414` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages failed to build and already failed to build on hydra master:

- alerta-server: log was empty
- gns3-gui: log was empty
- gns3-server: log was empty
- openai: log was empty
- python39Packages.spacy-loggers: log was empty
- python39Packages.wandb: log was empty

  2 packages failed to build and are new build failures:

- netbox: log was empty
- (python39Packages.openai): log was empty

7 packages built:

- cura
- home-assistant-component-tests.sentry
- moodle-dl
- moz-phab
- python39Packages.django-rq
- python39Packages.sentry-sdk
- tribler
