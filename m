From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] looking-glass-client: allow terminal to be disabled
Date: Sat, 05 Mar 2022 06:54:58 +0000
Message-ID: <158819.rc820057735@nixpkgs.nixlore.dev>
In-Reply-To: <158819.patch.0f0d3556d12d@nixpkgs.nixlore.dev>
References: <158819@nixpkgs.nixlore.dev> <158819.patch.0f0d3556d12d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158819#discussion_r820057735
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/looking-glass-client/default.nix b/pkgs/applications/virtualization/looking-glass-client/default.nix
> @@ -2,6 +2,7 @@
>  , freefont_ttf, spice-protocol, nettle, libbfd, fontconfig, libffi, expat
>  , libxkbcommon, libGL, libXext, libXrandr, libXi, libXScrnSaver, libXinerama
>  , libXcursor, libXpresent, wayland, wayland-protocols
> +, terminal ? true

With this name I find it risky.  When someone adds a top-level `terminal` package, it will get auto-passed here instead of `true`.
