From: "AluisioASG" <AluisioASG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.openapi-spec-validator: add missing dependency on openapi-schema-validator
Date: Tue, 27 Apr 2021 02:19:04 +0000
Message-ID: <120793.c827264301@nixpkgs.nixlore.dev>
In-Reply-To: <120793@nixpkgs.nixlore.dev>
References: <120793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120793#issuecomment-827264301
X-GitHub-Login: AluisioASG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- `connexion` is incompatible with `openapi-spec-validator` 0.3.x: https://github.com/zalando/connexion/issues/1343
- `flask-appbuilder` seems to be missing a matching version of `flask-jwt-extended`, ~~which from what I'm seeing we already provide~~ actually we don't (since #117452) but [search.nixos.org](https://search.nixos.org) doesn't show it was updated; https://github.com/dpgaspar/Flask-AppBuilder/pull/1610 should make it work again
- `apache-airflow` depends on `flask-appbuilder`
