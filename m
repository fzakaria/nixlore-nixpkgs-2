From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cosmic-{comp,panel,applets}: init
Date: Sat, 26 Aug 2023 04:43:21 +0000
Message-ID: <251365.rc1306321037@nixpkgs.nixlore.dev>
In-Reply-To: <251365.patch.d339e621cc3a@nixpkgs.nixlore.dev>
References: <251365@nixpkgs.nixlore.dev> <251365.patch.d339e621cc3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251365#discussion_r1306321037
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/cosmic/applets/default.nix b/pkgs/applications/window-managers/cosmic/applets/default.nix
> @@ -0,0 +1,58 @@
> +{ lib, stdenv, fetchFromGitHub, cargo, just, pkg-config, rustPlatform
> +, dbus, glib, libxkbcommon, pulseaudio, wayland

Bummer that the dependencies on `dbus` and `pulseaudio` are hard dependencies.  Upstream seems to like `dbus`, so I won't annoy them with a PR.

I think this will be the first time I've had to resort to `libcardiacarrest`.
