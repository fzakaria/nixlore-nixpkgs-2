From: "kmicklas" <kmicklas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpvScripts.mpvacious: init at 0.12
Date: Sat, 16 Jan 2021 16:31:54 +0000
Message-ID: <109545.rc558952524@nixpkgs.nixlore.dev>
In-Reply-To: <109545.rc558948846@nixpkgs.nixlore.dev>
References: <109545@nixpkgs.nixlore.dev> <109545.rc558948846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109545#discussion_r558952524
X-GitHub-Login: kmicklas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/scripts/mpvacious.nix b/pkgs/applications/video/mpv/scripts/mpvacious.nix
> @@ -0,0 +1,33 @@
> +{ lib, stdenv, fetchzip, curl, xclip }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "mpvacious";
> +  version = "v0.12";
> +  src = fetchzip {
> +    url = "https://github.com/Ajatt-Tools/mpvacious/archive/${version}.tar.gz";
> +    sha256 = "1xz4qh2ibfv03m3pfdasim9byvlm78wigx1linmih19vgg99vky2";

I originally had it this way but wasn't confident. :smile:
