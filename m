From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] isabelle: 2020 -> 2021
Date: Sun, 07 Mar 2021 16:20:58 +0000
Message-ID: <115339.rc589053252@nixpkgs.nixlore.dev>
In-Reply-To: <115339.patch.c30bf7628a46@nixpkgs.nixlore.dev>
References: <115339@nixpkgs.nixlore.dev> <115339.patch.c30bf7628a46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115339#discussion_r589053252
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/naproche/default.nix b/pkgs/applications/science/logic/naproche/default.nix
> @@ -0,0 +1,26 @@
> +{ lib, fetchFromGitHub, haskellPackages }:
> +with haskellPackages; mkDerivation {
> +  pname = "Naproche-SAD";
> +  version = "0.1.0.0";
> +  src = fetchFromGitHub {

```suggestion
  version = "0.1.0.0";

  src = fetchFromGitHub {
```
