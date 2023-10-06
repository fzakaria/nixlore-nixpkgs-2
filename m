From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] candy-icons: init at unstable-2023-12-31
Date: Fri, 06 Oct 2023 17:28:27 +0000
Message-ID: <259294.rc1349126056@nixpkgs.nixlore.dev>
In-Reply-To: <259294.r1662400266@nixpkgs.nixlore.dev>
References: <259294@nixpkgs.nixlore.dev> <259294.r1662400266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259294#discussion_r1349126056
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -29287,6 +29287,8 @@ with pkgs;
>  
>    caladea = callPackage ../data/fonts/caladea { };
>  
> +  candy-icons = callPackage ../data/icons/candy-icons { };

Use the new [`pkgs/by-name`](https://github.com/NixOS/nixpkgs/tree/master/pkgs/by-name) format so you don't have to edit this file
