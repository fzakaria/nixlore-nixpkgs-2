From: "zzzsyyy" <zzzsyyy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] commit-mono: 1.136 -> 1.138
Date: Tue, 19 Sep 2023 08:15:50 +0000
Message-ID: <255672.rc1329745591@nixpkgs.nixlore.dev>
In-Reply-To: <255672.rc1329728195@nixpkgs.nixlore.dev>
References: <255672@nixpkgs.nixlore.dev> <255672.rc1329728195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255672#discussion_r1329745591
X-GitHub-Login: zzzsyyy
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

this seems to be the structure of upstream's zip file

Details
```
> ouch l CommitMono-1.138.zip --tree
Archive: ~/CommitMono-1.138.zip
└── CommitMono-1.138
   ├── CommitMono-400-Italic.otf
   ├── custom-settings.json
   ├── CommitMono-700-Regular.otf
   ├── CommitMono-400-Regular.otf
   ├── ttfautohint
   │  ├── CommitMono-400-Regular.ttf
   │  ├── CommitMono-700-Regular.ttf
   │  ├── CommitMono-400-Italic.ttf
   │  └── CommitMono-700-Italic.ttf
   ├── installation.txt
   ├── license.txt
   └── CommitMono-700-Italic.otf
```
