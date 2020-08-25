From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] odafileconverter: init at 21.7.0.0
Date: Tue, 25 Aug 2020 12:54:58 +0000
Message-ID: <95392.rc476425192@nixpkgs.nixlore.dev>
In-Reply-To: <95392.patch.0ab4ca0b4939@nixpkgs.nixlore.dev>
References: <95392@nixpkgs.nixlore.dev> <95392.patch.0ab4ca0b4939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95392#discussion_r476425192
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/odafileconverter/default.nix b/pkgs/applications/graphics/odafileconverter/default.nix
> @@ -0,0 +1,49 @@
> +{ lib, stdenv, mkDerivation, dpkg, fetchurl, qtbase }:
> +
> +let
> +  version = "21.7.0.0";

I've been able to find the download link at https://www.opendesign.com/guestfiles/oda_file_converter ; but could you add a comment stating where you found the version number? I can find it nowhere in the page
