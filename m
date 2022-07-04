From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.typogrify: reduce dependencies
Date: Mon, 04 Jul 2022 22:30:59 +0000
Message-ID: <180120.rc913284124@nixpkgs.nixlore.dev>
In-Reply-To: <180120.patch.ed488f48566c@nixpkgs.nixlore.dev>
References: <180120@nixpkgs.nixlore.dev> <180120.patch.ed488f48566c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180120#discussion_r913284124
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/typogrify/default.nix b/pkgs/development/python-modules/typogrify/default.nix
> @@ -2,31 +2,33 @@
> [...]
>  , smartypants
> -, jinja2
>  }:
>  
>  buildPythonPackage rec {
>    pname = "typogrify";
>    version = "2.0.7";
> -  disabled = isPyPy;

if we're removing this check, we can also remove it from the argument list
