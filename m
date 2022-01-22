From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] flask-{wtf,admin} fixes
Date: Sat, 22 Jan 2022 18:57:42 +0000
Message-ID: <156188.rc790174336@nixpkgs.nixlore.dev>
In-Reply-To: <156188@nixpkgs.nixlore.dev>
References: <156188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156188#discussion_r790174336
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ihatemoney/default.nix b/pkgs/development/python-modules/ihatemoney/default.nix
> @@ -93,7 +93,7 @@ buildPythonPackage rec {
>      )
>      flask-restful
>      flask-talisman
> -    flask_wtf
> +    flask_wtf.wtforms2

I think we should check if we can fetch https://github.com/spiral-project/ihatemoney/pull/916.
