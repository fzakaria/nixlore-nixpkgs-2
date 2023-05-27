From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] weston: 11.0.2 -> 12.0.1; clean up; adopt
Date: Sat, 27 May 2023 11:27:56 +0000
Message-ID: <234061.rc1207893550@nixpkgs.nixlore.dev>
In-Reply-To: <234061.patch.d4ef336af46a@nixpkgs.nixlore.dev>
References: <234061@nixpkgs.nixlore.dev> <234061.patch.d4ef336af46a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234061#discussion_r1207893550
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/weston/default.nix b/pkgs/applications/window-managers/weston/default.nix
> @@ -1,12 +1,16 @@
> [...]
> -, mesa, wayland, wayland-protocols
> -, pipewire ? null, pango ? null, freerdp ? null
> -, libXcursor ? null, libva ? null, libwebp ? null, xwayland ? null
> -# beware of null defaults, as the parameters *are* supplied by callPackage by default
> -, buildDemo ? true
> -, buildRemoting ? true, gst_all_1
> +, cairo, dbus, lcms2, libdrm, libevdev, libinput, libjpeg, libxkbcommon, mesa
> +, seatd, wayland, wayland-protocols

An example of a change (swapping mesa and seatd) that makes the diffs unnecessarily difficult to read IMO.
