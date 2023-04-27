From: "emilytrau" <emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/35] stdenv: begin work on 256b bootstrap i.e. Trusting Trust
Date: Thu, 27 Apr 2023 12:32:46 +0000
Message-ID: <227914.rc1179082327@nixpkgs.nixlore.dev>
In-Reply-To: <227914.rc1174987092@nixpkgs.nixlore.dev>
References: <227914@nixpkgs.nixlore.dev> <227914.rc1174987092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227914#discussion_r1179082327
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/trusting-trust/tinycc/default.nix b/pkgs/os-specific/linux/trusting-trust/tinycc/default.nix
> @@ -0,0 +1,138 @@
> [...]
> +, mkKaemDerivation
> +, fetchurl
> +, callPackage
> +, mes
> +}:
> +let
> +  version = "unstable-2023-04-20";
> +  src = builtins.fetchTarball {

That sounds perfect! Who would we need to ping to make that happen?
