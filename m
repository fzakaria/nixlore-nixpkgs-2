From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] knightos-kcc: init at 4.0.0
Date: Fri, 21 Aug 2020 15:35:05 +0000
Message-ID: <95891.rc474774423@nixpkgs.nixlore.dev>
In-Reply-To: <95891.patch.cfa59f2cdb7c@nixpkgs.nixlore.dev>
References: <95891@nixpkgs.nixlore.dev> <95891.patch.cfa59f2cdb7c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95891#discussion_r474774423
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/kcc/default.nix b/pkgs/development/compilers/kcc/default.nix
> @@ -0,0 +1,23 @@
> +{ stdenv, fetchFromGitHub, cmake, asciidoc, pkgconfig, bison, flex, boost}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "kcc";
> +

```suggestion
```

Standard style ;).
