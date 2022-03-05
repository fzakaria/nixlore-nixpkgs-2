From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] i3a: init at 2.0.1
Date: Sat, 05 Mar 2022 22:33:53 +0000
Message-ID: <161625.rc820154672@nixpkgs.nixlore.dev>
In-Reply-To: <161625.patch.fbbb238998a5@nixpkgs.nixlore.dev>
References: <161625@nixpkgs.nixlore.dev> <161625.patch.fbbb238998a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161625#discussion_r820154672
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -33523,6 +33523,8 @@ with pkgs;
>  
>    DisnixWebService = callPackage ../tools/package-management/disnix/DisnixWebService { };
>  
> +  i3a = callPackage ../misc/i3a { };

I'm not sure if this should go in `../applications/window-managers/i3`. There is some unofficial stuff in there like this package.
