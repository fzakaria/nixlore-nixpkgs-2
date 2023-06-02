From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] telegram-desktop: 4.8.1 -> 4.8.3
Date: Fri, 02 Jun 2023 18:46:08 +0000
Message-ID: <235535.rc1214698595@nixpkgs.nixlore.dev>
In-Reply-To: <235535.patch.4fb5325fdffd@nixpkgs.nixlore.dev>
References: <235535@nixpkgs.nixlore.dev> <235535.patch.4fb5325fdffd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235535#discussion_r1214698595
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/default.nix b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/default.nix
> @@ -73,15 +75,15 @@ let
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "telegramdesktop";
>      repo = "tdesktop";
>      rev = "v${version}";
>      fetchSubmodules = true;
> -    sha256 = "0mxxfh70dffkrq76nky3pwrk10s1q4ahxx2ddb58dz8igq6pl4zi";
> +    hash = "1xpmkv8lix3iifn96cx3fcd8nv58jpygl406l9ay47fia543vy3y";

Indeed, the hash is invalid here and needs to be recalculated.
