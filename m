From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] epson-201401w: init at 1.0.0
Date: Thu, 20 Jan 2022 14:31:33 +0000
Message-ID: <155464.rc788820385@nixpkgs.nixlore.dev>
In-Reply-To: <155464.patch.39b3e3fa2b3a@nixpkgs.nixlore.dev>
References: <155464@nixpkgs.nixlore.dev> <155464.patch.39b3e3fa2b3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155464#discussion_r788820385
X-GitHub-Login: 06kellyjac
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

```suggestion
in stdenvNoCC.mkDerivation {
```

Does this work with `stdenvNoCC`? If it doesn't just leave it as is :)
