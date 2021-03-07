From: "meithecatte" <meithecatte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] isabelle: 2020 -> 2021
Date: Sun, 07 Mar 2021 16:48:34 +0000
Message-ID: <115339.rc589056902@nixpkgs.nixlore.dev>
In-Reply-To: <115339.rc589053185@nixpkgs.nixlore.dev>
References: <115339@nixpkgs.nixlore.dev> <115339.rc589053185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115339#discussion_r589056902
X-GitHub-Login: meithecatte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/isabelle/sha1.nix b/pkgs/applications/science/logic/isabelle/sha1.nix
> @@ -0,0 +1,27 @@
> +{ stdenv, lib, fetchhg }:
> +
> +stdenv.mkDerivation {
> +  name = "isabelle-sha1";

AFAICS this component has no concept of version.
