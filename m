From: "paperdigits" <paperdigits@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hdrmerge: init at unstable-2020-11-12
Date: Sat, 29 Jan 2022 03:04:43 +0000
Message-ID: <157087.rc794989737@nixpkgs.nixlore.dev>
In-Reply-To: <157087.rc794442859@nixpkgs.nixlore.dev>
References: <157087@nixpkgs.nixlore.dev> <157087.rc794442859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157087#discussion_r794989737
X-GitHub-Login: paperdigits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -25169,6 +25169,11 @@ with pkgs;
>  
>    haruna = libsForQt5.callPackage ../applications/video/haruna { };
>  
> +  hdrmerge = callPackage ../applications/graphics/hdrmerge {
> +    qtbase = qt5.qtbase;
> +    wrapQtAppsHook = qt5.wrapQtAppsHook;
> +  };

done
