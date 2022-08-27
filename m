From: "xerbalind" <xerbalind@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gruvbox-material-icons-gtk: init at unstable-2021-07-25
Date: Sat, 27 Aug 2022 20:37:06 +0000
Message-ID: <188402.rc956621175@nixpkgs.nixlore.dev>
In-Reply-To: <188402.rc956584073@nixpkgs.nixlore.dev>
References: <188402@nixpkgs.nixlore.dev> <188402.rc956584073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188402#discussion_r956621175
X-GitHub-Login: xerbalind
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

I assumed, as breeze-icons sits in the scope of libsForQt5 and I noticed others are using plasma5Packages for breeze-icons too.
