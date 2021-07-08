From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.apache-airflow: 1.10.5 -> 2.1.1
Date: Thu, 08 Jul 2021 12:01:07 +0000
Message-ID: <128632.c876379363@nixpkgs.nixlore.dev>
In-Reply-To: <128632@nixpkgs.nixlore.dev>
References: <128632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128632#issuecomment-876379363
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 128632` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build and already failed to build on hydra master:

- apache-airflow: log was empty
- python38Packages.apache-airflow: log was empty
- python38Packages.flask-appbuilder: plain log <https://termbin.com/w77h>  |  pretty log  <https://htmlpreview.github.io/?https://gist.githubusercontent.com/SuperSandroBot/e48a271a7858bcef7e502871d18ca1dd/raw/index.html>
- python39Packages.flask-appbuilder: log was empty

  1 package failed to build and are new build failure:

- python39Packages.apache-airflow: log was empty

6 packages built:

- python38Packages.marshmallow-oneofschema
- python38Packages.python-nvd3
- python38Packages.sqlalchemy-jsonfield
- python39Packages.marshmallow-oneofschema
- python39Packages.python-nvd3
- python39Packages.sqlalchemy-jsonfield
