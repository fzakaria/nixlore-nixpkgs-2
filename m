From: "m-bdf" <m-bdf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rofi: 1.7.0 -> 1.7.1, init rofi-wayland at 1.7.1-wayland1
Date: Mon, 29 Nov 2021 11:55:03 +0000
Message-ID: <147758.rc758291586@nixpkgs.nixlore.dev>
In-Reply-To: <147758.rc758221201@nixpkgs.nixlore.dev>
References: <147758@nixpkgs.nixlore.dev> <147758.rc758221201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147758#discussion_r758291586
X-GitHub-Login: m-bdf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/rofi/default.nix b/pkgs/applications/misc/rofi/default.nix
> @@ -18,18 +19,22 @@
>  , flex
>  , librsvg
>  , check
> +, waylandSupport ? false, wayland-protocols, wayland

Putting optional inputs depending on a boolean option next to it (or more generally, related options on the same line) by hand seems to be a common style (e.g. in [enlightenment](https://github.com/NixOS/nixpkgs/blob/43a211293497e1c2596836f8c711f3319dd667d3/pkgs/desktops/enlightenment/enlightenment/default.nix#L16), [waffle](https://github.com/NixOS/nixpkgs/blob/43a211293497e1c2596836f8c711f3319dd667d3/pkgs/development/libraries/waffle/default.nix#L14), [firefox](https://github.com/NixOS/nixpkgs/blob/43a211293497e1c2596836f8c711f3319dd667d3/pkgs/applications/networking/browsers/firefox/common.nix#L26), [bemenu](https://github.com/NixOS/nixpkgs/blob/43a211293497e1c2596836f8c711f3319dd667d3/pkgs/applications/misc/bemenu/default.nix#L4), [deadbeef](https://github.com/NixOS/nixpkgs/blob/43a211293497e1c2596836f8c711f3319dd667d3/pkgs/applications/audio/deadbeef/default.nix), [qemu](https://github.com/NixOS/nixpkgs/blob/43a211293497e1c2596836f8c711f3319dd667d3/pkgs/applications/virtualization/qemu/default.nix) to name a few).
I'm totally fine with full auto-formatting though :smile:
