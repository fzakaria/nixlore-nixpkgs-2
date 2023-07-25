From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.maestral/maestral-qt: 1.7.3 -> 1.8.0; python3Packages.survey 3.4.3 -> 4.5.4
Date: Tue, 25 Jul 2023 07:24:17 +0000
Message-ID: <245249.rc1273112174@nixpkgs.nixlore.dev>
In-Reply-To: <245249.rc1272893966@nixpkgs.nixlore.dev>
References: <245249@nixpkgs.nixlore.dev> <245249.rc1272893966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245249#discussion_r1273112174
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/survey/default.nix b/pkgs/development/python-modules/survey/default.nix
> @@ -2,22 +2,22 @@
> [...]
> -, wrapio
> +, setuptools-scm
>  }:
>  
>  buildPythonPackage rec {
>    pname = "survey";
> -  version = "3.4.3";
> +  version = "4.5.4";

Sure, done.
