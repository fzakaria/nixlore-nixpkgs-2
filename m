From: "simonkampe" <simonkampe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snapmaker-luban: init at 4.0.3
Date: Wed, 03 Nov 2021 18:31:20 +0000
Message-ID: <144156.rc742225663@nixpkgs.nixlore.dev>
In-Reply-To: <144156.rc742097543@nixpkgs.nixlore.dev>
References: <144156@nixpkgs.nixlore.dev> <144156.rc742097543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144156#discussion_r742225663
X-GitHub-Login: simonkampe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/snapmaker-luban/default.nix b/pkgs/applications/misc/snapmaker-luban/default.nix
> @@ -0,0 +1,85 @@
> [...]
> +, libX11, libXScrnSaver, libXcomposite, libXcursor, libXdamage, libXext
> +, libXfixes, libXi, libXrandr, libXrender, libXtst, libxcb, pango
> +, gcc-unwrapped, udev
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "snapmaker-luban";
> +  desktopName = "Snapmaker Luban";

Moved string to desktopItem instead.
