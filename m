From: "zzzsyyy" <zzzsyyy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beeper: init at 3.71.16
Date: Tue, 11 Jul 2023 00:30:49 +0000
Message-ID: <241992.rc1259031993@nixpkgs.nixlore.dev>
In-Reply-To: <241992.patch.f88c7b0f71c0@nixpkgs.nixlore.dev>
References: <241992@nixpkgs.nixlore.dev> <241992.patch.f88c7b0f71c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241992#discussion_r1259031993
X-GitHub-Login: zzzsyyy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/beeper/default.nix b/pkgs/applications/networking/instant-messengers/beeper/default.nix
> @@ -0,0 +1,23 @@
> +{ lib, mkDerivation, fetchurl, appimageTools, imagemagick, libsecret, ... }:
> +let
> +  pname = "beeper";
> +  version = "3.62.20";
> +  src = fetchurl {
> +    url = "${pname}-${version}.AppImage::https://download.beeper.com/linux/appImage/x64";
> +    sha256 = "5389e24ff3cef9acc6f137d24d37e9ef319c865ef81fa3337d407f927f087e31";

Is it possible to change `sha256 =` to the more recommended `hash =`
