From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.typing-extensions: 4.5.0 -> 4.7.1
Date: Sat, 15 Jul 2023 20:55:41 +0000
Message-ID: <243715.rc1264560016@nixpkgs.nixlore.dev>
In-Reply-To: <243715.rc1264553863@nixpkgs.nixlore.dev>
References: <243715@nixpkgs.nixlore.dev> <243715.rc1264553863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243715#discussion_r1264560016
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/typing-extensions/default.nix b/pkgs/development/python-modules/typing-extensions/default.nix
> @@ -8,15 +8,15 @@
>  
>  buildPythonPackage rec {
>    pname = "typing-extensions";
> -  version = "4.5.0";
> +  version = "4.7.1";
>    format = "pyproject";
>  
>    disabled = pythonOlder "3.6";

Done in [force-push](https://github.com/NixOS/nixpkgs/compare/7fc3327aecfd10adc917b265e23e3d0b12d2cf90..ebccac00dbf2301b08cc5aa67504e65743b24325). Thx!

Maybe worth a headsup that `4.7.*` will also be the last version to support `3.7` moving on to `3.8`-only afterwards.
