From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpvScripts.mpvacious: init at 0.12
Date: Sat, 16 Jan 2021 16:35:59 +0000
Message-ID: <109545.rc558954027@nixpkgs.nixlore.dev>
In-Reply-To: <109545.patch.6960160acb50@nixpkgs.nixlore.dev>
References: <109545@nixpkgs.nixlore.dev> <109545.patch.6960160acb50@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109545#discussion_r558954027
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/scripts/mpvacious.nix b/pkgs/applications/video/mpv/scripts/mpvacious.nix
> @@ -0,0 +1,34 @@
> +{ lib, stdenv, fetchzip, curl, xclip }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "mpvacious";
> +  version = "0.12";
> +
> +  src = fetchzip {

use fetchFromGitHub instead
