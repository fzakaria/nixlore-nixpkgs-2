From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sentry-sdk: fix build, python3Packages.weasyprint:
Date: Wed, 11 May 2022 13:21:33 +0000
Message-ID: <172180.c1123755434@nixpkgs.nixlore.dev>
In-Reply-To: <172180@nixpkgs.nixlore.dev>
References: <172180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172180#issuecomment-1123755434
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 172180` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

3 packages marked as broken and skipped:

- python39Packages.spacy
- python39Packages.spacy-transformers
- python39Packages.textacy

  3 packages failed to build and already failed to build on hydra master:

- openai: log was empty
- python39Packages.spacy-loggers: log was empty
- python39Packages.wandb: log was empty

  1 package failed to build and are new build failure:

- (python39Packages.openai): log was empty

24 packages built:

- alerta-server
- cura
- gns3-gui
- gns3-server
- home-assistant-component-tests.sentry
- moodle-dl
- moz-phab
- netbox
- octoprint
- python310Packages.dnachisel
- python310Packages.flametree
- python310Packages.trytond
- python310Packages.weasyprint
- python310Packages.xml2rfc
- python39Packages.django-rq
- python39Packages.dnachisel
- python39Packages.flametree
- python39Packages.sentry-sdk
- trytond (python39Packages.trytond)
- python39Packages.weasyprint
- xml2rfc (python39Packages.xml2rfc)
- skytemple
- sourcehut.metasrht
- tribler
