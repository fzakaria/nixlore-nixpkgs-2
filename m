From: "CoelacanthusHex" <CoelacanthusHex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Add fcitx5
Date: Mon, 23 Nov 2020 12:34:31 +0000
Message-ID: <104658.rc528671486@nixpkgs.nixlore.dev>
In-Reply-To: <104658.patch.ea1e46a232cc@nixpkgs.nixlore.dev>
References: <104658@nixpkgs.nixlore.dev> <104658.patch.ea1e46a232cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104658#discussion_r528671486
X-GitHub-Login: CoelacanthusHex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libime/default.nix b/pkgs/development/libraries/libime/default.nix
> @@ -0,0 +1,35 @@
> +{ stdenv
> +, fetchFromGitHub
> +, cmake
> +, extra-cmake-modules
> +, boost
> +, python3
> +, fcitx5
> +}:

as in Fedora, it maybe need eigen3, zlib, liblzma, bzip2 or some of them (package in Fedora)
