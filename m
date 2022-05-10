From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pydyf: fix failing tests
Date: Tue, 10 May 2022 11:08:39 +0000
Message-ID: <172295.c1122248098@nixpkgs.nixlore.dev>
In-Reply-To: <172295@nixpkgs.nixlore.dev>
References: <172295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172295#issuecomment-1122248098
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 172295` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  30 packages failed to build:

- alerta-server
- cura
- gns3-gui
- gns3-server
- home-assistant-component-tests.sentry
- moodle-dl
- moz-phab
- netbox
- octoprint
- openai (python39Packages.openai)
- python310Packages.dnachisel
- python310Packages.flametree
- python310Packages.trytond
- python310Packages.weasyprint
- python310Packages.xml2rfc
- python39Packages.django-rq
- python39Packages.dnachisel
- python39Packages.flametree
- python39Packages.sentry-sdk
- python39Packages.spacy
- python39Packages.spacy-loggers
- python39Packages.spacy-transformers
- python39Packages.textacy
- trytond (python39Packages.trytond)
- python39Packages.wandb
- python39Packages.weasyprint
- xml2rfc (python39Packages.xml2rfc)
- skytemple
- sourcehut.metasrht
- tribler

  2 packages built:

- python310Packages.pydyf
- python39Packages.pydyf

All the build issues are now caused by `python39Packages.weasyprint` build failure, so I would recommend merging this and focusing in fixing this dep in `master`.
