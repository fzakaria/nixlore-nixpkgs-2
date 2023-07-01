From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wolfstoneextract: init at 1.2
Date: Sat, 01 Jul 2023 21:46:15 +0000
Message-ID: <240583.rc1248986067@nixpkgs.nixlore.dev>
In-Reply-To: <240583.rc1248983847@nixpkgs.nixlore.dev>
References: <240583@nixpkgs.nixlore.dev> <240583.rc1248983847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240583#discussion_r1248986067
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/wolfstoneextract/default.nix b/pkgs/games/wolfstoneextract/default.nix
> @@ -0,0 +1,29 @@
> +{ lib
> +, stdenv
> +, fetchFromBitbucket
> +, cmake
> +}:
> +
> +stdenv.mkDerivation rec {

Thanks for the tip! I'll do some reading. In the meantime, I've added your suggestion & successfully built it.
