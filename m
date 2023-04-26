From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zplug: update the output path
Date: Wed, 26 Apr 2023 09:00:54 +0000
Message-ID: <228284.rc1177568021@nixpkgs.nixlore.dev>
In-Reply-To: <228284.patch.395a7ede9d91@nixpkgs.nixlore.dev>
References: <228284@nixpkgs.nixlore.dev> <228284.patch.395a7ede9d91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228284#discussion_r1177568021
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/zsh/zplug/default.nix b/pkgs/shells/zsh/zplug/default.nix
> @@ -17,8 +17,8 @@ stdenv.mkDerivation rec {
>    dontPatch = true;
>  
>    installPhase = ''
> -    mkdir -p $out
> -    cp -r $src/* $out/
> +    mkdir -p $out/share/zplug
> +    cp -r $src/* $out/share/zplug/

Let's at least rescue `bin` to `/bin` and `doc/man` to `/share/man`...
