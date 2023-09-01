From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] space-station-14-launcher: 0.21.1 -> 0.22.1
Date: Fri, 01 Sep 2023 13:20:59 +0000
Message-ID: <240410.rc1313021706@nixpkgs.nixlore.dev>
In-Reply-To: <240410.patch.2efca809cd1c@nixpkgs.nixlore.dev>
References: <240410@nixpkgs.nixlore.dev> <240410.patch.2efca809cd1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240410#discussion_r1313021706
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/space-station-14-launcher/space-station-14-launcher.nix b/pkgs/games/space-station-14-launcher/space-station-14-launcher.nix
> @@ -121,7 +121,7 @@ buildDotnetModule rec {
>  
>    postInstall = ''
>      mkdir -p $out/lib/space-station-14-launcher/loader
> -    cp -r SS14.Loader/bin/${buildType}/*/* $out/lib/space-station-14-launcher/loader/
> +    cp -r SS14.Loader/bin/${buildType}/*/*/* $out/lib/space-station-14-launcher/loader/

Why is this necessary?
