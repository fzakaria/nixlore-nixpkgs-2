From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protonup-qt: init at 2.7.4
Date: Sat, 05 Nov 2022 23:17:01 +0000
Message-ID: <199294.rc1014738835@nixpkgs.nixlore.dev>
In-Reply-To: <199294.rc1014726298@nixpkgs.nixlore.dev>
References: <199294@nixpkgs.nixlore.dev> <199294.rc1014726298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199294#discussion_r1014738835
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -29189,6 +29189,8 @@ with pkgs;
>  
>    pixinsight = libsForQt5.callPackage ../applications/graphics/pixinsight { };
>  
> +  protonup-qt-bin = python3Packages.callPackage ../applications/misc/protonup-qt { };

I disagree. It's still useful to know that a package is a binary package from the get-go.
