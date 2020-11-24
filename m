From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] devede: 4.8.8 -> 4.16.0, move to GitLab
Date: Tue, 24 Nov 2020 21:42:25 +0000
Message-ID: <104806.rc529896211@nixpkgs.nixlore.dev>
In-Reply-To: <104806.patch.edd823b713c6@nixpkgs.nixlore.dev>
References: <104806@nixpkgs.nixlore.dev> <104806.patch.edd823b713c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104806#discussion_r529896211
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/devede/default.nix b/pkgs/applications/video/devede/default.nix
> @@ -1,18 +1,18 @@
> [...]
> +{ stdenv, fetchFromGitLab, python3Packages, ffmpeg_3, mplayer, vcdimager, cdrkit, dvdauthor
>  , gtk3, gettext, wrapGAppsHook, gdk-pixbuf, gobject-introspection }:
>  
>  let
>    inherit (python3Packages) dbus-python buildPythonApplication pygobject3 urllib3 setuptools;
>  
>  in buildPythonApplication {
> -  name = "devede-4.8.8";

Please use pname + version.
