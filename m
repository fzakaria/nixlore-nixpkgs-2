From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] notsodeep: init at 2019.5.29
Date: Sun, 20 Dec 2020 13:30:41 +0000
Message-ID: <107254.rc546377523@nixpkgs.nixlore.dev>
In-Reply-To: <107254.patch.b4e6563868ea@nixpkgs.nixlore.dev>
References: <107254@nixpkgs.nixlore.dev> <107254.patch.b4e6563868ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107254#discussion_r546377523
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -699,6 +699,8 @@ in
>  
>    albert = libsForQt5.callPackage ../applications/misc/albert {};
>  
> +  notsodeep = callPackage ../tools/networking/notsodeep { };

Put this below in the file, so the packages are alphabetically sorted.
