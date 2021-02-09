From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minizinc, minizincide: 2.4.3 -> 2.5.3
Date: Tue, 09 Feb 2021 14:00:37 +0000
Message-ID: <112514.rc572906307@nixpkgs.nixlore.dev>
In-Reply-To: <112514.patch.9da3fd6a0974@nixpkgs.nixlore.dev>
References: <112514@nixpkgs.nixlore.dev> <112514.patch.9da3fd6a0974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112514#discussion_r572906307
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/minizinc/default.nix b/pkgs/development/tools/minizinc/default.nix
> @@ -1,6 +1,6 @@
>  { lib, stdenv, fetchFromGitHub, fetchpatch, cmake, flex, bison }:
>  let
> -  version = "2.4.3";
> +  version = "2.5.3";

That let in could be converted into a rec.
