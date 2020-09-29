From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oq: fix build
Date: Tue, 29 Sep 2020 12:49:29 +0000
Message-ID: <99040.rc496688962@nixpkgs.nixlore.dev>
In-Reply-To: <99040.patch.892712e26052@nixpkgs.nixlore.dev>
References: <99040@nixpkgs.nixlore.dev> <99040.patch.892712e26052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99040#discussion_r496688962
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/oq/default.nix b/pkgs/development/tools/oq/default.nix
> @@ -11,6 +11,14 @@ crystal.buildCrystalPackage rec {
>      sha256 = "1zg4kxpfi3sap4cwp42zg46j5dv0nf926qdqm7k22ncm6jdrgpgw";
>    };
>  
> +  patches = [
> +    (fetchpatch {

please add a comment as to whether this can be removed when bumped
