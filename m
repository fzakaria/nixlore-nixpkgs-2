From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vscode.fhs: add buildFHSUserEnv wrapped version
Date: Wed, 04 Nov 2020 04:25:11 +0000
Message-ID: <99968.rc517090399@nixpkgs.nixlore.dev>
In-Reply-To: <99968.rc517008273@nixpkgs.nixlore.dev>
References: <99968@nixpkgs.nixlore.dev> <99968.rc517008273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99968#discussion_r517090399
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/generic.nix b/pkgs/applications/editors/vscode/generic.nix
> @@ -1,7 +1,7 @@
>  { stdenv, lib, makeDesktopItem
>  , unzip, libsecret, libXScrnSaver, wrapGAppsHook
>  , gtk2, atomEnv, at-spi2-atk, autoPatchelfHook
> -, systemd, fontconfig, libdbusmenu
> +, systemd, fontconfig, libdbusmenu, buildFHSUserEnvBubblewrap

I was thinking about this, but I'm starting to like having dependency mapping in two places less.
