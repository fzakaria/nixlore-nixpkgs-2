From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nsxiv: init at 27.1
Date: Wed, 13 Oct 2021 13:32:49 +0000
Message-ID: <141497.rc728067554@nixpkgs.nixlore.dev>
In-Reply-To: <141497.patch.68d15c2c7383@nixpkgs.nixlore.dev>
References: <141497@nixpkgs.nixlore.dev> <141497.patch.68d15c2c7383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141497#discussion_r728067554
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/nsxiv/default.nix b/pkgs/applications/graphics/nsxiv/default.nix
> @@ -0,0 +1,33 @@
> +{ lib, stdenv, fetchFromGitHub, libXft, imlib2, giflib, libexif, conf ? null }:
> +
> +with lib;
> +
> +stdenv.mkDerivation rec {

```suggestion
stdenv.mkDerivation rec {
```
