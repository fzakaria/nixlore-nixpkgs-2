From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] flask-{wtf,admin} fixes
Date: Sat, 22 Jan 2022 19:01:33 +0000
Message-ID: <156188.rc790174636@nixpkgs.nixlore.dev>
In-Reply-To: <156188.patch.ea59f201e644@nixpkgs.nixlore.dev>
References: <156188@nixpkgs.nixlore.dev> <156188.patch.ea59f201e644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156188#discussion_r790174636
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flask-appbuilder/default.nix b/pkgs/development/python-modules/flask-appbuilder/default.nix
> @@ -48,7 +48,7 @@ buildPythonPackage rec {
>      flask_login
>      flask-openid
>      flask_sqlalchemy
> -    flask_wtf
> +    flask_wtf.wtforms2

We should check if https://github.com/dpgaspar/Flask-AppBuilder/pull/1734 is already enough.
