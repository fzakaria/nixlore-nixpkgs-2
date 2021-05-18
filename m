From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zprint: init at 1.1.2
Date: Tue, 18 May 2021 01:10:44 +0000
Message-ID: <123150.rc633962325@nixpkgs.nixlore.dev>
In-Reply-To: <123150.patch.eacbb570cd0e@nixpkgs.nixlore.dev>
References: <123150@nixpkgs.nixlore.dev> <123150.patch.eacbb570cd0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123150#discussion_r633962325
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/zprint/default.nix b/pkgs/development/tools/zprint/default.nix
> @@ -0,0 +1,50 @@
> +{ stdenv, lib, fetchurl, graalvm11-ce, glibcLocales }:
> +
> +with lib;
> +stdenv.mkDerivation rec {

```suggestion
stdenv.mkDerivation rec {
```
