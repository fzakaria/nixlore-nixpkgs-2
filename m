From: "yoav-lavi" <yoav-lavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] commit-mono: 1.136 -> 1.138
Date: Tue, 19 Sep 2023 08:00:59 +0000
Message-ID: <255672.rc1329728413@nixpkgs.nixlore.dev>
In-Reply-To: <255672.patch.24849a18bc15@nixpkgs.nixlore.dev>
References: <255672@nixpkgs.nixlore.dev> <255672.patch.24849a18bc15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255672#discussion_r1329728413
X-GitHub-Login: yoav-lavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/commit-mono/default.nix b/pkgs/data/fonts/commit-mono/default.nix
> @@ -20,7 +20,8 @@ stdenvNoCC.mkDerivation rec {
>  
>    installPhase = ''
>      runHook preInstall
> -    install -Dm644 -t $out/share/fonts/opentype/ *.otf
> +    install -Dm644 -t $out/share/fonts/opentype/ CommitMono-${version}/*.otf
> +    install -Dm644 -t $out/share/fonts/truetype/ CommitMono-${version}/ttfautohint/*.ttf

See above
