From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcloud: Init at 1.8.8
Date: Sat, 20 Jun 2020 20:44:11 +0000
Message-ID: <91182.rc443158685@nixpkgs.nixlore.dev>
In-Reply-To: <91182.rc443154507@nixpkgs.nixlore.dev>
References: <91182@nixpkgs.nixlore.dev> <91182.rc443154507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91182#discussion_r443158685
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/pcloud/default.nix b/pkgs/applications/networking/pcloud/default.nix
> @@ -0,0 +1,110 @@
> [...]
> +{
> +  # Build dependencies
> +  appimageTools, autoPatchelfHook, fetchzip, stdenv,
> +
> +  # Runtime dependencies;
> +  # A few additional ones (e.g. Node) are already shipped together with the
> +  # AppImage, so we don't have to duplicate them here.
> +  alsaLib, dbus-glib, fuse, gnome3, libdbusmenu-gtk2, libudev, nss

Yep.

For future reference, useful information on the failure can typically be found in the details link -- if you click the red X on your earlier commit, there's a details link that sends you to a gist, showing the failure log. This would have at least alerted you to something strange going on with libudev.
