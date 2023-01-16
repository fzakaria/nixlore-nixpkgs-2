From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-epub-thumbnailer: init at 1.7
Date: Mon, 16 Jan 2023 20:00:15 +0000
Message-ID: <211138.rc1071550374@nixpkgs.nixlore.dev>
In-Reply-To: <211138@nixpkgs.nixlore.dev>
References: <211138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211138#discussion_r1071550374
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/default.nix b/pkgs/desktops/gnome/default.nix
> @@ -240,6 +240,8 @@ lib.makeScope pkgs.newScope (self: with self; {
>  
>    gnome-applets = callPackage ./misc/gnome-applets { };
>  
> +  gnome-epub-thumbnailer = callPackage ./misc/gnome-epub-thumbnailer { };

Could you please move this to top-level? We are trying to minimize the use of `gnome` package set.
