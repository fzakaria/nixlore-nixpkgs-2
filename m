From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] borealis-cursors: init at 2.0
Date: Sat, 23 Sep 2023 07:52:19 +0000
Message-ID: <256799.rc1334939285@nixpkgs.nixlore.dev>
In-Reply-To: <256799.r1640799859@nixpkgs.nixlore.dev>
References: <256799@nixpkgs.nixlore.dev> <256799.r1640799859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256799#discussion_r1334939285
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -370,6 +370,8 @@ with pkgs;
>  
>    bootstrap-studio = callPackage ../development/web/bootstrap-studio { };
>  
> +  borealis-cursors = callPackage ../data/icons/borealis-cursors { };

Can you use the new by-name structure https://github.com/NixOS/nixpkgs/tree/master/pkgs/by-name#name-based-package-directories ?
