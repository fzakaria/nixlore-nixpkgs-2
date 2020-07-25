From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] SL1ToPhoton: init at 0.1.3
Date: Sat, 25 Jul 2020 10:55:42 +0000
Message-ID: <93792.rc460393179@nixpkgs.nixlore.dev>
In-Reply-To: <93792.rc460342730@nixpkgs.nixlore.dev>
References: <93792@nixpkgs.nixlore.dev> <93792.rc460342730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93792#discussion_r460393179
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -3060,6 +3060,9 @@ in
>  
>    doom-bcc = callPackage ../games/zdoom/bcc-git.nix { };
>  
> +  # syntax warnings on 3.8

I am for using the default `python3Packages` here.
