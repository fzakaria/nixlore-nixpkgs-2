From: "jwijenbergh" <jwijenbergh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Qtile: 0.22.1 -> 0.23.0
Date: Mon, 25 Sep 2023 11:49:05 +0000
Message-ID: <257211.rc1335774480@nixpkgs.nixlore.dev>
In-Reply-To: <257211.rc1335675553@nixpkgs.nixlore.dev>
References: <257211@nixpkgs.nixlore.dev> <257211.rc1335675553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257211#discussion_r1335774480
X-GitHub-Login: jwijenbergh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -11041,9 +11039,7 @@ self: super: with self; {
>  
>    qtconsole = callPackage ../development/python-modules/qtconsole { };
>  
> -  qtile = callPackage ../development/python-modules/qtile {
> -    wlroots = pkgs.wlroots_0_15;
> -  };
> +  qtile = callPackage ../development/python-modules/qtile {};

Thanks. I thought sway didn't have this but I didn't look correctly.
