From: "moni-dz" <moni-dz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] river: make XWayland support optional
Date: Thu, 27 Jan 2022 13:50:41 +0000
Message-ID: <157002.rc793623168@nixpkgs.nixlore.dev>
In-Reply-To: <157002.patch.9bdb7643f479@nixpkgs.nixlore.dev>
References: <157002@nixpkgs.nixlore.dev> <157002.patch.9bdb7643f479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157002#discussion_r793623168
X-GitHub-Login: moni-dz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/river/default.nix b/pkgs/applications/window-managers/river/default.nix
> @@ -13,10 +13,13 @@
>  , udev
>  , libevdev
>  , libinput
> -, libX11
>  , libGL
> +, xwaylandSupport ? true, libX11 ? null

Remove `libX11 ? null`, and the assertion below it.
