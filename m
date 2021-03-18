From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Dlang update
Date: Thu, 18 Mar 2021 15:14:48 +0000
Message-ID: <115265.rc596966433@nixpkgs.nixlore.dev>
In-Reply-To: <115265.patch.6cfbedcac298@nixpkgs.nixlore.dev>
References: <115265@nixpkgs.nixlore.dev> <115265.patch.6cfbedcac298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115265#discussion_r596966433
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/literate-programming/Literate/default.nix b/pkgs/development/tools/literate-programming/Literate/default.nix
> @@ -1,16 +1,16 @@
> [...]
> +{ lib, stdenv, fetchgit, ldc, dub }:
>  
>  stdenv.mkDerivation {
>    pname = "Literate";
> -  version = "unstable-2020-09-02";
> +  version = "unstable-2021-01-22";
>  
>    src = fetchgit {

That should use fetchFromGitHub.
