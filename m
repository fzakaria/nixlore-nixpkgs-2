From: "maxhille" <maxhille@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aether: init at 2.0.0-dev.15
Date: Wed, 14 Jul 2021 08:56:05 +0000
Message-ID: <130105.rc669423795@nixpkgs.nixlore.dev>
In-Reply-To: <130105.rc669116470@nixpkgs.nixlore.dev>
References: <130105@nixpkgs.nixlore.dev> <130105.rc669116470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130105#discussion_r669423795
X-GitHub-Login: maxhille
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/aether/default.nix b/pkgs/applications/networking/aether/default.nix
> @@ -0,0 +1,89 @@
> [...]
> +, fetchurl
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "aether";
> +  version = "2.0.0-dev15";
> +  binaryName = "AetherP2P";
> +  desktopName = "Aether";

This should be addresses as part of https://github.com/NixOS/nixpkgs/pull/130105/commits/647d9c9d77e505f4d526352ba3b7dcd2dde64e0c
