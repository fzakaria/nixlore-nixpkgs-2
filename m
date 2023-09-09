From: "hexchen" <hexchen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Init Blackmagic Decklink driver at 12.5
Date: Sat, 09 Sep 2023 17:11:30 +0000
Message-ID: <247042.rc1320611014@nixpkgs.nixlore.dev>
In-Reply-To: <247042.rc1320609988@nixpkgs.nixlore.dev>
References: <247042@nixpkgs.nixlore.dev> <247042.rc1320609988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247042#discussion_r1320611014
X-GitHub-Login: hexchen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -3511,6 +3511,8 @@ with pkgs;
>  
>    bkyml = callPackage ../tools/misc/bkyml { };
>  
> +  blackmagicDesktopVideo = callPackage ../tools/video/blackmagic-desktop-video { };

done
