From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Steam native remove
Date: Thu, 21 Apr 2022 19:05:44 +0000
Message-ID: <161997.rc855512495@nixpkgs.nixlore.dev>
In-Reply-To: <161997.rc821404185@nixpkgs.nixlore.dev>
References: <161997@nixpkgs.nixlore.dev> <161997.rc821404185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161997#discussion_r855512495
X-GitHub-Login: jonringer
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

We probably shouldn't be using a steam runtime for `minigalaxy`, steam itself is unfree, so it's expected to need unfree to use steam (or downstream package)
