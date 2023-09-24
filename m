From: "Anomalocaridid" <Anomalocaridid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xplr: add desktop file and icons
Date: Sun, 24 Sep 2023 03:28:30 +0000
Message-ID: <256775.rc1335095150@nixpkgs.nixlore.dev>
In-Reply-To: <256775.rc1334910079@nixpkgs.nixlore.dev>
References: <256775@nixpkgs.nixlore.dev> <256775.rc1334910079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256775#discussion_r1335095150
X-GitHub-Login: Anomalocaridid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/file-managers/xplr/default.nix b/pkgs/applications/file-managers/xplr/default.nix
> @@ -23,6 +23,11 @@ rustPlatform.buildRustPackage rec {
>      rm .cargo/config
>    '';
>  
> +  postInstall = ''
> +    mkdir -p $out/share
> +    cp assets/desktop/xplr.desktop $out/share

The icons are now copied as well
