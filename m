From: "sophrosyne97" <sophrosyne97@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hobbes: fix build error
Date: Fri, 21 May 2021 23:23:49 +0000
Message-ID: <123944.rc637295580@nixpkgs.nixlore.dev>
In-Reply-To: <123944.rc637294478@nixpkgs.nixlore.dev>
References: <123944@nixpkgs.nixlore.dev> <123944.rc637294478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123944#discussion_r637295580
X-GitHub-Login: sophrosyne97
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/hobbes/default.nix b/pkgs/development/tools/hobbes/default.nix
> @@ -20,8 +20,10 @@ stdenv.mkDerivation {
>      ncurses
>      readline
>      zlib
> +    libxml2
>    ];
>  
> +

fixed
