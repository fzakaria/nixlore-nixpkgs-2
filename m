From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] android-image-utils: init at 2012-08-08
Date: Fri, 06 Nov 2020 01:32:54 +0000
Message-ID: <102959.rc518471652@nixpkgs.nixlore.dev>
In-Reply-To: <102959.patch.51ebd6183e0d@nixpkgs.nixlore.dev>
References: <102959@nixpkgs.nixlore.dev> <102959.patch.51ebd6183e0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102959#discussion_r518471652
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/android-image-utils/default.nix b/pkgs/development/mobile/android-image-utils/default.nix
> @@ -0,0 +1,26 @@
> +{ stdenv, fetchFromGitHub, autoreconfHook, zlib }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "android-image-utils";
> +  version = "2012-08-08";

This package is really old and the last commit is 8 years old. Also it probably needs updates for newer Android versions past 4.4. Is there any good reason why it still should be added to nixpkgs?
