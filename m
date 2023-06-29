From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teyjus: unstable-2019-07-26 -> 2.1.1
Date: Thu, 29 Jun 2023 19:53:33 +0000
Message-ID: <240562.rc1247103795@nixpkgs.nixlore.dev>
In-Reply-To: <240562.rc1247034126@nixpkgs.nixlore.dev>
References: <240562@nixpkgs.nixlore.dev> <240562.rc1247034126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240562#discussion_r1247103795
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/teyjus/default.nix b/pkgs/development/compilers/teyjus/default.nix
> @@ -1,42 +1,31 @@
> [...]
> -stdenv.mkDerivation rec {
> +buildDunePackage rec {
>    pname = "teyjus";
> -  version = "unstable-2019-07-26";
> +  version = "2.1.1";
> +
> +  minimalOCamlVersion = "4.05";
> +  duneVersion = "3";

Removed both of these lines.
