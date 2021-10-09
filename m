From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ocamlPackages.tezos-*: 8.3 -> 10.2
Date: Sat, 09 Oct 2021 19:04:08 +0000
Message-ID: <134424.rc725524519@nixpkgs.nixlore.dev>
In-Reply-To: <134424.patch.4282e2f5394f@nixpkgs.nixlore.dev>
References: <134424@nixpkgs.nixlore.dev> <134424.patch.4282e2f5394f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134424#discussion_r725524519
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ff/pbt.nix b/pkgs/development/ocaml-modules/ff/pbt.nix
> @@ -0,0 +1,19 @@
> +{ lib, fetchFromGitLab, buildDunePackage, zarith, ff-sig, alcotest }:
> +
> +buildDunePackage {
> +  pname = "ff-pbt";
> +  inherit (ff-sig) version src doCheck useDune2;
> +

```suggestion

  minimalOCamlVersion = "4.08";

```
