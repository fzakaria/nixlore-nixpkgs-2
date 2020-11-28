From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Python: rename internal parameters related to splicing and fix splicing
Date: Sat, 28 Nov 2020 15:31:46 +0000
Message-ID: <105155.rc532052095@nixpkgs.nixlore.dev>
In-Reply-To: <105155.rc532051911@nixpkgs.nixlore.dev>
References: <105155@nixpkgs.nixlore.dev> <105155.rc532051911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105155#discussion_r532052095
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/cpython/2.7/default.nix b/pkgs/development/interpreters/python/cpython/2.7/default.nix
> @@ -38,6 +38,7 @@ assert x11Support -> tcl != null
>  with stdenv.lib;
>  
>  let
> +  buildPackages = pkgsBuildHost;

I use `buildPackages` here because this is what people are most familiar with.
