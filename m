From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] deepin(library): init at 20.8
Date: Wed, 25 Jan 2023 13:13:49 +0000
Message-ID: <210477.rc1086625200@nixpkgs.nixlore.dev>
In-Reply-To: <210477.patch.b904688e476f@nixpkgs.nixlore.dev>
References: <210477@nixpkgs.nixlore.dev> <210477.patch.b904688e476f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210477#discussion_r1086625200
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/deepin/library/deepin-wayland-protocols/default.nix b/pkgs/desktops/deepin/library/deepin-wayland-protocols/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +, fetchFromGitHub
> +, cmake
> +, extra-cmake-modules
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "deepin-wayland-protocols";
> +  version = "1.6.0-deepin.1.2";

It can't be used in `src.rev`?
