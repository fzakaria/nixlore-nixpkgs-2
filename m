From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] meson: 0.57.1 -> 0.60.3, gst-plugins-base 1.18.4 -> 1.18.5
Date: Sat, 01 Jan 2022 14:46:49 +0000
Message-ID: <144779.c1003568533@nixpkgs.nixlore.dev>
In-Reply-To: <144779@nixpkgs.nixlore.dev>
References: <144779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144779#issuecomment-1003568533
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are still some references to meson_0_60 that need to be cleaned up.
<pre>pkgs/applications/misc/metadata-cleaner/default.nix:12:, meson_0_60
pkgs/applications/misc/metadata-cleaner/default.nix:38:    meson_0_60
pkgs/development/libraries/libadwaita/default.nix:8:, meson_0_60
pkgs/development/libraries/libadwaita/default.nix:42:    meson_0_60
pkgs/development/libraries/wlroots/0.15.nix:1:{ lib, stdenv, fetchFromGitLab, meson_0_60, ninja, pkg-config, wayland-scanner
pkgs/development/libraries/wlroots/0.15.nix:26:  nativeBuildInputs = [ meson_0_60 ninja pkg-config wayland-scanner ];
</pre>
