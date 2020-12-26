From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] conduktor: init at 2.15.1
Date: Sat, 26 Dec 2020 19:49:04 +0000
Message-ID: <107642.rc549025261@nixpkgs.nixlore.dev>
In-Reply-To: <107642.patch.365db22b059d@nixpkgs.nixlore.dev>
References: <107642@nixpkgs.nixlore.dev> <107642.patch.365db22b059d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107642#discussion_r549025261
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/conduktor/default.nix b/pkgs/applications/misc/conduktor/default.nix
> @@ -0,0 +1,53 @@
> +{ stdenv, fetchurl, jdk11, unzip, makeWrapper, makeDesktopItem, copyDesktopItems }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "conduktor";
> +  version = "2.7.2";
> +  src = fetchurl {

```suggestion
  version = "2.7.2";

  src = fetchurl {
```
