From: "Lunarequest" <Lunarequest@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] epson-201401w: init at 1.0.0
Date: Thu, 20 Jan 2022 15:29:55 +0000
Message-ID: <155464.rc788878873@nixpkgs.nixlore.dev>
In-Reply-To: <155464.rc788820385@nixpkgs.nixlore.dev>
References: <155464@nixpkgs.nixlore.dev> <155464.rc788820385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155464#discussion_r788878873
X-GitHub-Login: Lunarequest
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/drivers/epson-201401w/default.nix b/pkgs/misc/drivers/epson-201401w/default.nix
> @@ -0,0 +1,69 @@
> +{ lib, stdenv, fetchurl, rpmextract, autoreconfHook, file, libjpeg, cups }:
> +
> +let
> +  version = "1.0.0";
> +  filterVersion = "1.0.0";
> +in stdenv.mkDerivation {

this doesn't work, it complains about not finding a `acceptable C compiler` while trying to build the filters
