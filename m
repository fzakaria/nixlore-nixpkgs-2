From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] packwiz: init
Date: Thu, 26 May 2022 03:01:19 +0000
Message-ID: <174591.rc882274505@nixpkgs.nixlore.dev>
In-Reply-To: <174591.rc882262970@nixpkgs.nixlore.dev>
References: <174591@nixpkgs.nixlore.dev> <174591.rc882262970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174591#discussion_r882274505
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1356,6 +1356,8 @@ with pkgs;
>      python = python3;
>    };
>  
> +  packwiz = callPackage ../tools/games/minecraft/packwiz { };

So that when buildGoModule changes it's default to 18, it's easier to update

Sorry, I only saw this change in another PR after the first batch of changes
