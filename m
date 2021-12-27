From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] treewide: switch to fetchFromGitHub
Date: Mon, 27 Dec 2021 00:11:38 +0000
Message-ID: <152297.rc775297731@nixpkgs.nixlore.dev>
In-Reply-To: <152297.rc775297551@nixpkgs.nixlore.dev>
References: <152297@nixpkgs.nixlore.dev> <152297.rc775297551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152297#discussion_r775297731
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/box2d/default.nix b/pkgs/development/libraries/box2d/default.nix
> @@ -22,6 +24,7 @@ stdenv.mkDerivation rec {
>    ];
>  
>    prePatch = ''
> +    find

thanks for noticing. stupid mistake
