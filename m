From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] fontbakery: init at 0.10.40
Date: Mon, 06 Nov 2023 22:40:43 +0000
Message-ID: <228099.rc1384123816@nixpkgs.nixlore.dev>
In-Reply-To: <228099.rc1364511767@nixpkgs.nixlore.dev>
References: <228099@nixpkgs.nixlore.dev> <228099.rc1364511767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228099#discussion_r1384123816
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1508,6 +1508,8 @@ with pkgs;
>  
>    font-v = with python3Packages; toPythonApplication font-v;
>  
> +  fontbakery = with python3Packages; toPythonApplication fontbakery;

It required as a module for https://github.com/notofonts/notobuilder/ which we would need if we ever want to build noto-fonts from source
