From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] solaar: 1.0.2 -> 1.0.5
Date: Tue, 11 May 2021 02:14:34 +0000
Message-ID: <122424.rc629799849@nixpkgs.nixlore.dev>
In-Reply-To: <122424.rc629210914@nixpkgs.nixlore.dev>
References: <122424@nixpkgs.nixlore.dev> <122424.rc629210914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122424#discussion_r629799849
X-GitHub-Login: peterhoeg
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

How about now?
