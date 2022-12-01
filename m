From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.torch: 1.12.1 -> 1.13.0
Date: Thu, 01 Dec 2022 21:50:37 +0000
Message-ID: <202769.rc1037592544@nixpkgs.nixlore.dev>
In-Reply-To: <202769.patch.4c1de1fcbe8f@nixpkgs.nixlore.dev>
References: <202769@nixpkgs.nixlore.dev> <202769.patch.4c1de1fcbe8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202769#discussion_r1037592544
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
> @@ -82,6 +82,7 @@ mapAliases ({
>    flask_sqlalchemy = flask-sqlalchemy; # added 2022-07-20
>    flask_testing = flask-testing; # added 2022-04-25
>    flask_wtf = flask-wtf; # added 2022-05-24
> +  functorch = throw "functorch is now part of the torch package and has therefore been removed."; # added 2022-12-01

```suggestion
  functorch = throw "functorch is now part of the torch package and has therefore been removed. See https://github.com/pytorch/functorch/releases/tag/v1.13.0 for more info."; # added 2022-12-01
```
