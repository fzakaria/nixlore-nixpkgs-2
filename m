From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] u001-font: init at unstable-2016-08-01
Date: Fri, 01 Jul 2022 03:27:18 +0000
Message-ID: <179732.rc911586356@nixpkgs.nixlore.dev>
In-Reply-To: <179732.rc911478416@nixpkgs.nixlore.dev>
References: <179732@nixpkgs.nixlore.dev> <179732.rc911478416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179732#discussion_r911586356
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/u001/default.nix b/pkgs/data/fonts/u001/default.nix
> @@ -0,0 +1,52 @@
> +{ lib, stdenv, fetchurl, unzip }:
> +
> +stdenv.mkDerivation rec {
> +  name = "U001";
> +  pname = "u001";

I'm not really sure what the best option here is. I disagree with not adding `-ttf` or `-font` as these will run into naming collisions fast and fonts are a different kind of software. I can ask around for suggestions as well on what to do here.
