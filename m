From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clarity-city: init at 1.0.0
Date: Wed, 04 Oct 2023 12:30:12 +0000
Message-ID: <258967.rc1345718399@nixpkgs.nixlore.dev>
In-Reply-To: <258967.r1657398910@nixpkgs.nixlore.dev>
References: <258967@nixpkgs.nixlore.dev> <258967.r1657398910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258967#discussion_r1345718399
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -29309,6 +29309,8 @@ with pkgs;
>  
>    chunk = callPackage ../data/fonts/chunk { };
>  
> +  clarity-city = callPackage ../data/fonts/clarity-city { };

Use the new [`pkgs/by-name`](https://github.com/NixOS/nixpkgs/tree/master/pkgs/by-name) format so you don't have to edit this file
