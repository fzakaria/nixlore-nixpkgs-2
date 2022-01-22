From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] purpur: init at 1.17.1r1428
Date: Sat, 22 Jan 2022 12:59:41 +0000
Message-ID: <150225.rc790140480@nixpkgs.nixlore.dev>
In-Reply-To: <150225.patch.e54ce2616e86@nixpkgs.nixlore.dev>
References: <150225@nixpkgs.nixlore.dev> <150225.patch.e54ce2616e86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150225#discussion_r790140480
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/purpur/default.nix b/pkgs/games/purpur/default.nix
> @@ -0,0 +1,40 @@
> +{ lib, stdenv, fetchurl, nixosTests, jre_headless, makeWrapper }:
> +stdenv.mkDerivation rec {

Just a minor formatting issue:
```suggestion
{ lib, stdenv, fetchurl, nixosTests, jre_headless, makeWrapper }:

stdenv.mkDerivation rec {
```
btw, i'd recommand running `nixpkgs-fmt` on your derivations to do trivial stuff like this automatically.
