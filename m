From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] [WIP] Lomiri DE
Date: Mon, 05 Apr 2021 22:59:53 +0000
Message-ID: <108366.rc607381808@nixpkgs.nixlore.dev>
In-Reply-To: <108366.patch.8232b29f522c@nixpkgs.nixlore.dev>
References: <108366@nixpkgs.nixlore.dev> <108366.patch.8232b29f522c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108366#discussion_r607381808
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/mir/generic.nix b/pkgs/applications/window-managers/mir/generic.nix
> @@ -0,0 +1,51 @@
> +{ stdenv, fetchFromGitHub
> +, cmake, pkg-config
> +, wayland, boost, egl-wayland, wlcs, libglvnd, glm, protobuf, capnproto, glog, lttng-ust, udev, glib, libxcb, libX11, libXau, libXcursor, libXdmcp, libXrender, libdrm, mesa, epoxy, nettle, libxkbcommon, libinput, libxmlxx, libuuid, freetype, libyamlcpp, python3, libevdev, umockdev, gtest, libsystemtap
> +
> +, version
> +, sha256
> +}:

```suggestion
, wayland, boost, egl-wayland, wlcs, libglvnd, glm, protobuf, capnproto, glog, lttng-ust, udev, glib
, libxcb, libX11, libXau, libXcursor, libXdmcp, libXrender, libdrm, mesa, epoxy, nettle, libxkbcommon
, libinput, libxmlxx, libuuid, freetype, libyamlcpp, python3, libevdev, umockdev, gtest, libsystemtap
, version, sha256
}:
```
