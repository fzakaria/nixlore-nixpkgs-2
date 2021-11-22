From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] numix-cursor-theme: 1.1 -> 1.2
Date: Mon, 22 Nov 2021 08:53:28 +0000
Message-ID: <146970.rc754058537@nixpkgs.nixlore.dev>
In-Reply-To: <146970.patch.10e89127994f@nixpkgs.nixlore.dev>
References: <146970@nixpkgs.nixlore.dev> <146970.patch.10e89127994f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146970#discussion_r754058537
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/numix-cursor-theme/default.nix b/pkgs/data/icons/numix-cursor-theme/default.nix
> @@ -1,28 +1,19 @@
> -{ lib, stdenv, fetchFromGitHub, fetchpatch, inkscape, xcursorgen }:
> +{ lib, stdenv, fetchFromGitHub, inkscape, xcursorgen }:
>  
>  stdenv.mkDerivation rec {
> -  version = "1.1";
> +  version = "1.2";
>    package-name = "numix-cursor-theme";
>    name = "${package-name}-${version}";

```suggestion
  pname = "numix-cursor-theme";
  version = "1.2";
```
