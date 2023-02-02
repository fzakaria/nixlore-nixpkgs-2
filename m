From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtkcord4: 0.0.6 -> 0.0.8
Date: Thu, 02 Feb 2023 12:53:35 +0000
Message-ID: <214151.rc1094490460@nixpkgs.nixlore.dev>
In-Reply-To: <214151.patch.862d70f7b3e2@nixpkgs.nixlore.dev>
References: <214151@nixpkgs.nixlore.dev> <214151.patch.862d70f7b3e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214151#discussion_r1094490460
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/gtkcord4/default.nix b/pkgs/applications/audio/gtkcord4/default.nix
> @@ -38,19 +41,27 @@ buildGoModule rec {
> [...]
>      libadwaita
>    ];
>  
>    tags = lib.optionals withLibadwaita [ "libadwaita" ];
>  
>    postInstall = ''
> -    install -D -m 444 -t $out/share/applications .nix/com.github.diamondburned.gtkcord4.desktop
> +    install -D -m 444 -t $out/share/applications nix/xyz.diamondb.gtkcord4.desktop

unclear what this is doing, but I trust you tested it and it was not working before?
