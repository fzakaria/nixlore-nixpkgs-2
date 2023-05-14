From: "devusb" <devusb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] plex-mpv-shim: add shader packs
Date: Sun, 14 May 2023 14:51:26 +0000
Message-ID: <231563.rc1193161116@nixpkgs.nixlore.dev>
In-Reply-To: <231563.rc1192902144@nixpkgs.nixlore.dev>
References: <231563@nixpkgs.nixlore.dev> <231563.rc1192902144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231563#discussion_r1193161116
X-GitHub-Login: devusb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/plex-mpv-shim/default.nix b/pkgs/applications/video/plex-mpv-shim/default.nix
> @@ -1,15 +1,13 @@
> [...]
>    version = "1.11.0";
>  
> -  src = fetchFromGitHub {
> -    owner = "iwalton3";
> -    repo = pname;
> -    rev = "refs/tags/v${version}";
> -    sha256 = "sha256-hUGKOJEDZMK5uhHoevFt1ay6QQEcoN4F8cPxln5uMRo=";
> +  src = fetchPypi {

Switched back to github source and added shader package.
