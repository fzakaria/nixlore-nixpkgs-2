From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gruvbox-material-icons-gtk: init at unstable-2021-07-25
Date: Sat, 27 Aug 2022 21:05:25 +0000
Message-ID: <188402.rc956623553@nixpkgs.nixlore.dev>
In-Reply-To: <188402.rc956584073@nixpkgs.nixlore.dev>
References: <188402@nixpkgs.nixlore.dev> <188402.rc956584073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188402#discussion_r956623553
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -25283,6 +25283,10 @@ with pkgs;
>      inherit (plasma5Packages) breeze-icons;
>    };
>  
> +  gruvbox-material-icons-gtk = callPackage ../data/icons/gruvbox-material-icons-gtk {
> +    inherit (plasma5Packages) breeze-icons;

Fair enough. I was just thinking that it being an icon set, it should be DE-agnostic.
