From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tabula-java: build from source
Date: Tue, 12 Sep 2023 14:00:10 +0000
Message-ID: <254251.rc1323092341@nixpkgs.nixlore.dev>
In-Reply-To: <254251.patch.20f87f261889@nixpkgs.nixlore.dev>
References: <254251@nixpkgs.nixlore.dev> <254251.patch.20f87f261889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254251#discussion_r1323092341
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/tabula-java/default.nix b/pkgs/applications/misc/tabula-java/default.nix
> @@ -1,24 +1,37 @@
> -{ stdenv, lib, fetchurl, jre, makeWrapper }:
> +{ fetchFromGitHub
> +, jre
> +, lib
> +, makeWrapper
> +, maven

```suggestion
{ lib
, maven
, fetchFromGitHub
, makeWrapper
, jre
```

https://nixos.org/manual/nixpkgs/stable/#sec-syntax
