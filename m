From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cosmic-{comp,panel,applets}: init
Date: Sat, 26 Aug 2023 09:38:10 +0000
Message-ID: <251365.rc1306390121@nixpkgs.nixlore.dev>
In-Reply-To: <251365.rc1306321037@nixpkgs.nixlore.dev>
References: <251365@nixpkgs.nixlore.dev> <251365.rc1306321037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251365#discussion_r1306390121
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/cosmic/applets/default.nix b/pkgs/applications/window-managers/cosmic/applets/default.nix
> @@ -0,0 +1,58 @@
> +{ lib, stdenv, fetchFromGitHub, cargo, just, pkg-config, rustPlatform
> +, dbus, glib, libxkbcommon, pulseaudio, wayland

I really wish each applet was it's own package.
