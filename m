From: "evanrichter" <evanrichter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minichlink: init at version bbe0e83
Date: Sun, 16 Jul 2023 18:02:12 +0000
Message-ID: <243828.rc1264722536@nixpkgs.nixlore.dev>
In-Reply-To: <243828.patch.387504855251@nixpkgs.nixlore.dev>
References: <243828@nixpkgs.nixlore.dev> <243828.patch.387504855251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243828#discussion_r1264722536
X-GitHub-Login: evanrichter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/embedded/minichlink/default.nix b/pkgs/development/embedded/minichlink/default.nix
> @@ -0,0 +1,35 @@
> +{ stdenv, lib, fetchFromGitHub, libusb1 }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "minichlink";
> +  version = "bbe0e83";

No harm using the full sha1 git hash
