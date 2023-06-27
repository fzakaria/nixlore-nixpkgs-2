From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] GDLauncher: init at 1.1.30
Date: Tue, 27 Jun 2023 01:01:57 +0000
Message-ID: <240020.rc1243008857@nixpkgs.nixlore.dev>
In-Reply-To: <240020.patch.ebac7daefa70@nixpkgs.nixlore.dev>
References: <240020@nixpkgs.nixlore.dev> <240020.patch.ebac7daefa70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240020#discussion_r1243008857
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/gdlauncher/default.nix b/pkgs/games/gdlauncher/default.nix
> @@ -0,0 +1,30 @@
> +{ pkgs, lib, ... }:
> +let
> +  pname = "gdlauncher";
> +  version = "1.1.30";
> +  name = "${pname}-${version}";
> +  src = pkgs.fetchurl {
> +    url = "https://github.com/gorilla-devs/GDLauncher/releases/download/v${version}/GDLauncher-linux-setup.AppImage";

Why are we fetching the prebuilt version instead of building it ourselves?
