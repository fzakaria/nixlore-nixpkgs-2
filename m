From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clapper: init at 0.4.0
Date: Tue, 08 Jun 2021 15:33:25 +0000
Message-ID: <126080.rc647560216@nixpkgs.nixlore.dev>
In-Reply-To: <126080.patch.d4726d156e22@nixpkgs.nixlore.dev>
References: <126080@nixpkgs.nixlore.dev> <126080.patch.d4726d156e22@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126080#discussion_r647560216
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/clapper/default.nix b/pkgs/applications/video/clapper/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +  ninja,
> +  libGL,
> +  wayland,
> +  wayland-protocols,
> +  desktop-file-utils,
> +  makeWrapper,
> +  shared-mime-info,
> +  meson, gjs, gtk4, gst_all_1}:

```suggestion
{ config, lib, stdenv, fetchFromGitHub
, glib
, gobject-introspection
, python3
, cmake
, pkg-config
, ninja
, libGL
, wayland
, wayland-protocols
, desktop-file-utils
, makeWrapper
, shared-mime-info
, meson, gjs, gtk4, gst_all_1
}:
```
