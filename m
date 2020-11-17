From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] android-image-utils: init at 2012-08-08
Date: Tue, 17 Nov 2020 18:19:53 +0000
Message-ID: <102959.rc525385199@nixpkgs.nixlore.dev>
In-Reply-To: <102959.rc518471652@nixpkgs.nixlore.dev>
References: <102959@nixpkgs.nixlore.dev> <102959.rc518471652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102959#discussion_r525385199
X-GitHub-Login: danieldk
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

Indeed, since upstream is unmaintained, the NUR seems to be the most appropriate place.
