From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k40-whisperer: Add desktop item
Date: Sat, 26 Aug 2023 22:58:37 +0000
Message-ID: <245437.rc1306574412@nixpkgs.nixlore.dev>
In-Reply-To: <245437.rc1278137310@nixpkgs.nixlore.dev>
References: <245437@nixpkgs.nixlore.dev> <245437.rc1278137310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245437#discussion_r1306574412
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/k40-whisperer/default.nix b/pkgs/applications/misc/k40-whisperer/default.nix
> @@ -46,14 +58,21 @@ in stdenv.mkDerivation rec {
> [...]
> +    gm convert "$out/scorchworks.ico" "$out/share/icons/hicolor/128x128/apps/k40-whisperer.png"
>  
>      makeWrapper '${pythonEnv.interpreter}' $out/bin/k40-whisperer \
>        --add-flags $out/k40_whisperer.py \
>        --prefix PYTHONPATH : $out
>    '';
>  
> +  desktopItems = [ desktopItem ];

sorry, I can't remember
