From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: replace '-git' packages with 'unstable-' in version
Date: Wed, 10 Nov 2021 19:05:27 +0000
Message-ID: <145396.rc746904308@nixpkgs.nixlore.dev>
In-Reply-To: <145396.patch.4a75b55dc21f@nixpkgs.nixlore.dev>
References: <145396@nixpkgs.nixlore.dev> <145396.patch.4a75b55dc21f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145396#discussion_r746904308
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/eql/default.nix b/pkgs/development/compilers/eql/default.nix
> @@ -1,8 +1,8 @@
>  { lib, stdenv, fetchgit, qt4, ecl, xorgserver, xkbcomp, xkeyboard_config }:
>  
>  stdenv.mkDerivation rec {
> -  version = src.rev;
> -  pname = "eql-git";
> +  version = "unstable-2012-12-10-${src.rev}";

```suggestion
  version = "unstable-2012-12-10";
```
