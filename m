From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] skytemple: 1.3.2 -> 1.3.10
Date: Fri, 15 Apr 2022 18:03:18 +0000
Message-ID: <162931.c1100266885@nixpkgs.nixlore.dev>
In-Reply-To: <162931@nixpkgs.nixlore.dev>
References: <162931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162931#issuecomment-1100266885
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 162931` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

4 packages marked as broken and skipped:

- python39Packages.pytest-sanic
- python39Packages.spacy
- python39Packages.spacy-transformers
- python39Packages.textacy

  8 packages failed to build and already failed to build on hydra master:

- dyndnsc: log was empty
- gns3-gui: log was empty
- gns3-server: log was empty
- moz-phab: log was empty
- netbox: log was empty
- octoprint: log was empty
- python39Packages.json-logging: log was empty
- python39Packages.sanic-auth: plain log <https://termbin.com/6m3v>  |  pretty log  <https://htmlpreview.github.io/?https://gist.githubusercontent.com/SuperSandroBot/a8c97a1d85eecfe6a8aeb55348536d5f/raw/index.html>

  18 packages failed to build and are new build failures:

- alerta-server: log was empty
- cura: log was empty
- home-assistant-component-tests.sentry: log was empty
- moodle-dl: log was empty
- openai: log was empty
- (python39Packages.openai): log was empty
- python310Packages.skytemple-dtef: log was empty
- python310Packages.skytemple-files: log was empty
- python310Packages.skytemple-ssb-debugger: log was empty
- python39Packages.django-rq: log was empty
- python39Packages.sentry-sdk: plain log <https://termbin.com/op6u>  |  pretty log  <https://htmlpreview.github.io/?https://gist.githubusercontent.com/SuperSandroBot/77793ccc0bbbe91517b8fee0d0ecf123/raw/index.html>
- python39Packages.skytemple-dtef: log was empty
- python39Packages.skytemple-files: log was empty
- python39Packages.skytemple-ssb-debugger: log was empty
- python39Packages.spacy-loggers: log was empty
- python39Packages.wandb: log was empty
- skytemple: log was empty
- tribler: log was empty

13 packages built:

- python310Packages.dungeon-eos
- python310Packages.gbulb
- python310Packages.py-desmume
- python310Packages.skytemple-rust
- python39Packages.dungeon-eos
- python39Packages.elastic-apm
- python39Packages.entrance
- python39Packages.entrance-with-router-features
- python39Packages.gbulb
- python39Packages.py-desmume
- python39Packages.sanic
- python39Packages.sanic-testing
- python39Packages.skytemple-rust

---

Not sure if staging already has the python-unstable fixes.

Already failing on staging-next. ~~Going to fix that with a PR against it.~~ @fabaff can you take a look at that?
