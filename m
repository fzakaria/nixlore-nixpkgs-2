From: "michaelBelsanti" <michaelBelsanti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protonup-qt: init at 2.7.4
Date: Thu, 03 Nov 2022 16:29:09 +0000
Message-ID: <199294.rc1013140252@nixpkgs.nixlore.dev>
In-Reply-To: <199294.rc1013108063@nixpkgs.nixlore.dev>
References: <199294@nixpkgs.nixlore.dev> <199294.rc1013108063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199294#discussion_r1013140252
X-GitHub-Login: michaelBelsanti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -29189,6 +29189,8 @@ with pkgs;
>  
>    pixinsight = libsForQt5.callPackage ../applications/graphics/pixinsight { };
>  
> +  protonup-qt = python3Packages.callPackage ../applications/misc/protonup-qt { };

Yes, my mistake. Fixed.
