From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] songrec: install /share
Date: Tue, 15 Jun 2021 01:32:44 +0000
Message-ID: <126891.rc651383139@nixpkgs.nixlore.dev>
In-Reply-To: <126891.rc651381378@nixpkgs.nixlore.dev>
References: <126891@nixpkgs.nixlore.dev> <126891.rc651381378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126891#discussion_r651383139
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/songrec/default.nix b/pkgs/applications/audio/songrec/default.nix
> @@ -25,6 +25,10 @@ rustPlatform.buildRustPackage rec {
>  
>    buildInputs = [ alsa-lib gtk3 openssl ffmpeg ];
>  
> +  postInstall = ''
> +    mv packaging/rootfs/usr/share "$out"/share

Why?
