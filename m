From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] android-image-utils: init at 2012-08-08
Date: Fri, 06 Nov 2020 08:04:19 +0000
Message-ID: <102959.rc518581643@nixpkgs.nixlore.dev>
In-Reply-To: <102959.rc518471652@nixpkgs.nixlore.dev>
References: <102959@nixpkgs.nixlore.dev> <102959.rc518471652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102959#discussion_r518581643
X-GitHub-Login: magnetophon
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

I used it yesterday in an attempt to fix my phone, so I figured I'd PR it.
