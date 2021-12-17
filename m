From: "krav" <krav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vlc: fix headphones mode; libspatialaudio: init at 0.3.0
Date: Fri, 17 Dec 2021 14:12:53 +0000
Message-ID: <150864.rc771424558@nixpkgs.nixlore.dev>
In-Reply-To: <150864.rc770221353@nixpkgs.nixlore.dev>
References: <150864@nixpkgs.nixlore.dev> <150864.rc770221353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150864#discussion_r771424558
X-GitHub-Login: krav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libspatialaudio/default.nix b/pkgs/development/libraries/libspatialaudio/default.nix
> @@ -0,0 +1,21 @@
> +{ lib, stdenv, fetchFromGitHub, cmake, libmysofa, zlib }:
> +stdenv.mkDerivation {
> +  name = "libspatialaudio";

Yup!
