From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] flashbench: 2012-06-06 -> 2020-01-23
Date: Fri, 12 Feb 2021 18:20:16 +0000
Message-ID: <112897.rc575427748@nixpkgs.nixlore.dev>
In-Reply-To: <112897.patch.363581bc7f03@nixpkgs.nixlore.dev>
References: <112897@nixpkgs.nixlore.dev> <112897.patch.363581bc7f03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112897#discussion_r575427748
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/flashbench/default.nix b/pkgs/os-specific/linux/flashbench/default.nix
> @@ -1,27 +1,32 @@
> -{ lib, stdenv, fetchgit }:
> +{ lib, stdenv, fetchFromGitHub }:
>  
>  stdenv.mkDerivation {
>    pname = "flashbench";
> -  version = "2012-06-06";
> +  version = "2020-01-23";

```suggestion
  version = "unstable-2020-01-23";
```
