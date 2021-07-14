From: "maxhille" <maxhille@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aether: init at 2.0.0-dev.15
Date: Wed, 14 Jul 2021 08:54:56 +0000
Message-ID: <130105.rc669422771@nixpkgs.nixlore.dev>
In-Reply-To: <130105.rc668908355@nixpkgs.nixlore.dev>
References: <130105@nixpkgs.nixlore.dev> <130105.rc668908355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130105#discussion_r669422771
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

I addressed this, please resolve if you are fine with it.
