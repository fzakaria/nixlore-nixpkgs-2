From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: rename name to pname&version
Date: Tue, 09 Nov 2021 15:18:28 +0000
Message-ID: <145205.rc745719434@nixpkgs.nixlore.dev>
In-Reply-To: <145205.patch.9480444dae9d@nixpkgs.nixlore.dev>
References: <145205@nixpkgs.nixlore.dev> <145205.patch.9480444dae9d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145205#discussion_r745719434
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/openvpn/openvpn_learnaddress.nix b/pkgs/tools/networking/openvpn/openvpn_learnaddress.nix
> @@ -1,7 +1,8 @@
> -{ lib, stdenv, fetchgit, makeWrapper,  coreutils, gawk, util-linux }:
> +{ lib, stdenv, fetchgit, makeWrapper, coreutils, gawk, util-linux }:
>  
>  stdenv.mkDerivation {
> -  name = "openvpn-learnaddress-19b03c3";
> +  pname = "openvpn-learnaddress";
> +  version = "unstable-19b03c3";

```suggestion
  version = "unstable-2013-10-21";
```
