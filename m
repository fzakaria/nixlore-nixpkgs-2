From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] sdrangel: 6.18.1 -> 6.20.3
Date: Sat, 16 Jul 2022 20:55:58 +0000
Message-ID: <169078.rc922720563@nixpkgs.nixlore.dev>
In-Reply-To: <169078.patch.f620a76e02ce@nixpkgs.nixlore.dev>
References: <169078@nixpkgs.nixlore.dev> <169078.patch.f620a76e02ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169078#discussion_r922720563
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/dab_lib/default.nix b/pkgs/development/libraries/dab_lib/default.nix
> @@ -0,0 +1,28 @@
> +{ lib, stdenv, fetchFromGitHub, cmake, pkg-config
> +, faad2, fftwFloat, zlib
> +} :
> +
> +stdenv.mkDerivation {
> +  pname = "dab_lib";
> +  version = "20211228";

```suggestion
  version = "unstable-2021-12-28";
```
