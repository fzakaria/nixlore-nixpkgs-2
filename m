From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] soundfont-arachno: init at 1.0
Date: Mon, 30 Oct 2023 03:33:47 +0000
Message-ID: <258963.rc1375633253@nixpkgs.nixlore.dev>
In-Reply-To: <258963.r1703197825@nixpkgs.nixlore.dev>
References: <258963@nixpkgs.nixlore.dev> <258963.r1703197825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258963#discussion_r1375633253
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -30178,6 +30178,8 @@ with pkgs;
>  
>    sorts-mill-goudy = callPackage ../data/fonts/sorts-mill-goudy { };
>  
> +  soundfont-arachno = callPackage ../data/soundfonts/arachno { };

would be better to put this in `pkgs/by-name`, and we can remove this line
