From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haxe: add 4.2.1 and update default version
Date: Fri, 19 Mar 2021 20:29:11 +0000
Message-ID: <116953.rc597957199@nixpkgs.nixlore.dev>
In-Reply-To: <116953.r616766581@nixpkgs.nixlore.dev>
References: <116953@nixpkgs.nixlore.dev> <116953.r616766581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116953#discussion_r597957199
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/extlib/1.7.8.nix b/pkgs/development/ocaml-modules/extlib/1.7.8.nix
> @@ -0,0 +1,30 @@
> +{ stdenv, lib, fetchurl, fetchpatch, ocaml, findlib, cppo, minimal ? true }:
> +
> +assert lib.versionAtLeast (lib.getVersion ocaml) "3.11";
> +

```nix
let
  minimal_flag = if minimal then "minimal=1" else "";
in
```
