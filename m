From: "CoelacanthusHex" <CoelacanthusHex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Add fcitx5
Date: Mon, 23 Nov 2020 12:36:26 +0000
Message-ID: <104658.rc528672500@nixpkgs.nixlore.dev>
In-Reply-To: <104658.rc528671486@nixpkgs.nixlore.dev>
References: <104658@nixpkgs.nixlore.dev> <104658.rc528671486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104658#discussion_r528672500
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

Maybe related to https://github.com/NixOS/nixpkgs/pull/104658#issuecomment-732069938
