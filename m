From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Steam native remove
Date: Thu, 21 Apr 2022 18:57:19 +0000
Message-ID: <161997.rc855506629@nixpkgs.nixlore.dev>
In-Reply-To: <161997.rc821404185@nixpkgs.nixlore.dev>
References: <161997@nixpkgs.nixlore.dev> <161997.rc821404185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161997#discussion_r855506629
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/packages/steam.section.md b/doc/builders/packages/steam.section.md
> @@ -56,7 +56,7 @@ Use `programs.steam.enable = true;` if you want to add steam to systemPackages a
>  
>  ## steam-run {#sec-steam-run}
>  
> -The FHS-compatible chroot used for Steam can also be used to run other Linux games that expect a FHS environment. To use it, install the `steam-run-native` package and run the game with
> +The FHS-compatible chroot used for Steam can also be used to run other Linux games that expect a FHS environment. To use it, install the `steam-run` package and run the game with

+1! I don't understand why this was removed without providing an alternative. it was very useful to me. programs like `minigalaxy` shouldn't require unfree dependencies
