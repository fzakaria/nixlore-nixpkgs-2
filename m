From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gog-downloader: init at 1.2.3
Date: Sun, 30 Jul 2023 21:10:33 +0000
Message-ID: <245971.rc1278619163@nixpkgs.nixlore.dev>
In-Reply-To: <245971.patch.c4f2ed207d8e@nixpkgs.nixlore.dev>
References: <245971@nixpkgs.nixlore.dev> <245971.patch.c4f2ed207d8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245971#discussion_r1278619163
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -41527,4 +41527,6 @@ with pkgs;
>  
>    wttrbar = callPackage ../applications/misc/wttrbar { };
>  
> +  gog-downloader = callPackage ../tools/games/gog-downloader { };

The letter `g` doesn't come after the letter `w`.
