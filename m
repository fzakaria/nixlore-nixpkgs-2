From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mymcplus: init at 3.0.5
Date: Sat, 29 Apr 2023 21:50:17 +0000
Message-ID: <222015.rc1181132649@nixpkgs.nixlore.dev>
In-Reply-To: <222015.rc1176925376@nixpkgs.nixlore.dev>
References: <222015@nixpkgs.nixlore.dev> <222015.rc1176925376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222015#discussion_r1181132649
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2220,6 +2220,8 @@ with pkgs;
>    mgba = callPackage ../applications/emulators/mgba {
>    };
>  
> +  mymcplus = callPackage ../tools/filesystems/mymcplus { };

Oh maybe `../tools/games/mymcplus` would be better?
