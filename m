From: "onsails" <onsails@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tabnine: fix binary permissions
Date: Fri, 27 Nov 2020 14:24:06 +0000
Message-ID: <105149.rc531630386@nixpkgs.nixlore.dev>
In-Reply-To: <105149.rc531627617@nixpkgs.nixlore.dev>
References: <105149@nixpkgs.nixlore.dev> <105149.rc531627617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105149#discussion_r531630386
X-GitHub-Login: onsails
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/tabnine/default.nix b/pkgs/development/tools/tabnine/default.nix
> @@ -24,6 +24,7 @@ in stdenv.mkDerivation rec {
>  
>    installPhase = ''
>      mkdir -p $out/bin
> +    chmod +x $src
>      ln -s $src $out/bin/TabNine

it works, thanks
