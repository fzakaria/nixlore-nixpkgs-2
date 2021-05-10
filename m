From: "spinus" <spinus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] solaar: 1.0.2 -> 1.0.5
Date: Mon, 10 May 2021 09:31:05 +0000
Message-ID: <122424.rc629210914@nixpkgs.nixlore.dev>
In-Reply-To: <122424.patch.9efdcb837a48@nixpkgs.nixlore.dev>
References: <122424@nixpkgs.nixlore.dev> <122424.patch.9efdcb837a48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122424#discussion_r629210914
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

maybe worth to add to package description, so it can be visible for the user from package manager?
