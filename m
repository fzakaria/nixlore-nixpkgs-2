From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] i3bar-river: init at 0.1.3
Date: Thu, 21 Sep 2023 06:24:15 +0000
Message-ID: <256425.rc1332532360@nixpkgs.nixlore.dev>
In-Reply-To: <256425.r1637003042@nixpkgs.nixlore.dev>
References: <256425@nixpkgs.nixlore.dev> <256425.r1637003042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256425#discussion_r1332532360
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -32978,6 +32978,8 @@ with pkgs;
>  
>    multilockscreen = callPackage ../misc/screensavers/multilockscreen { };
>  
> +  i3bar-river = callPackage ../applications/misc/i3bar-river { };

can you use the new by-name structure?

https://github.com/NixOS/nixpkgs/tree/master/pkgs/by-name#name-based-package-directories
