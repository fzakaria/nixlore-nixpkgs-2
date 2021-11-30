From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] airsonic-advanced: init at 11.0.0-SNAPSHOT.20211116202136
Date: Tue, 30 Nov 2021 19:22:10 +0000
Message-ID: <146476.rc759590443@nixpkgs.nixlore.dev>
In-Reply-To: <146476.patch.0c359f5a428e@nixpkgs.nixlore.dev>
References: <146476@nixpkgs.nixlore.dev> <146476.patch.0c359f5a428e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146476#discussion_r759590443
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/misc/airsonic-advanced/default.nix b/pkgs/servers/misc/airsonic-advanced/default.nix
> @@ -0,0 +1,28 @@
> +{ lib, stdenv, fetchurl, nixosTests }:
> +
> +stdenv.mkDerivation rec {

```suggestion
stdenvNoCC.mkDerivation rec {
```
we don't compile anything.
