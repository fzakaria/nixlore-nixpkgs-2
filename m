From: "spinus" <spinus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] solaar: 1.0.2 -> 1.0.5
Date: Mon, 10 May 2021 10:31:27 +0000
Message-ID: <122424.rc629248715@nixpkgs.nixlore.dev>
In-Reply-To: <122424.rc629210914@nixpkgs.nixlore.dev>
References: <122424@nixpkgs.nixlore.dev> <122424.rc629210914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122424#discussion_r629248715
X-GitHub-Login: spinus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/solaar/default.nix b/pkgs/applications/misc/solaar/default.nix
> @@ -1,40 +1,50 @@
>  { fetchFromGitHub, lib, gobject-introspection, gtk3, python3Packages }:
> -# Although we copy in the udev rules here, you probably just want to use logitech-udev-rules instead of
> -# adding this to services.udev.packages on NixOS
> +
> +# Although we copy in the udev rules here, you probably just want to use
> +# logitech-udev-rules instead of adding this to services.udev.packages on NixOS

sorry, that was not my point. My point was that if somebody installs the package and it doesn't work, the description says what steps need to be done to enable udev rules (it can be to enable hardware.logitech, sure)
