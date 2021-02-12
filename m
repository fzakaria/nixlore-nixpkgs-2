From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frozen-bubble: add desktop file
Date: Fri, 12 Feb 2021 04:32:26 +0000
Message-ID: <112716.rc574984111@nixpkgs.nixlore.dev>
In-Reply-To: <112716.rc574613783@nixpkgs.nixlore.dev>
References: <112716@nixpkgs.nixlore.dev> <112716.rc574613783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112716#discussion_r574984111
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/frozen-bubble/default.nix b/pkgs/games/frozen-bubble/default.nix
> @@ -17,6 +28,10 @@ perlPackages.buildPerlModule {
>  
>    perlPreHook = "export LD=$CC";
>  
> +  postInstall = ''
> +    install -Dm444 -t $out/share/applications ${desktopItem}/share/applications/*

Oh, I didn't know about that - thanks!
