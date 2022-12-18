From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpvScripts.inhibit_gnome: init at 0.1.3
Date: Sun, 18 Dec 2022 16:52:29 +0000
Message-ID: <203838.rc1051632524@nixpkgs.nixlore.dev>
In-Reply-To: <203838@nixpkgs.nixlore.dev>
References: <203838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203838#discussion_r1051632524
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/scripts/inhibit_gnome.nix b/pkgs/applications/video/mpv/scripts/inhibit_gnome.nix
> @@ -0,0 +1,31 @@
> +{ lib, stdenv, fetchFromGitHub, pkg-config, dbus, mpv-unwrapped }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "mpv_inhibit_gnome";

```suggestion
  pname = "mpv-inhibit-gnome";
```
