From: "tomcur" <tomcur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] distrho-ports: fix rpath, simplify dependencies
Date: Mon, 12 Apr 2021 19:28:54 +0000
Message-ID: <119229.rc611897463@nixpkgs.nixlore.dev>
In-Reply-To: <119229.rc611895175@nixpkgs.nixlore.dev>
References: <119229@nixpkgs.nixlore.dev> <119229.rc611895175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119229#discussion_r611897463
X-GitHub-Login: tomcur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/distrho/default.nix b/pkgs/applications/audio/distrho/default.nix
> @@ -34,31 +31,34 @@ stdenv.mkDerivation rec {
> [...]
>    meta = with lib; {
>      homepage = "http://distrho.sourceforge.net/ports";
>      description = "Linux audio plugins and LV2 ports";
>      longDescription = ''
>        Includes:
>          arctican-function
>          arctican-pilgrim
> +        CHOW

I had missed this, thank you.
