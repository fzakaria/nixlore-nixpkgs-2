From: "snglth" <snglth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] utahfs: init at 1.0
Date: Sat, 04 Jul 2020 10:20:45 +0000
Message-ID: <91060.rc449760354@nixpkgs.nixlore.dev>
In-Reply-To: <91060.rc449675037@nixpkgs.nixlore.dev>
References: <91060@nixpkgs.nixlore.dev> <91060.rc449675037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91060#discussion_r449760354
X-GitHub-Login: snglth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -26839,4 +26839,6 @@ in
>    vpsfree-client = callPackage ../tools/virtualization/vpsfree-client {};
>  
>    gpio-utils = callPackage ../os-specific/linux/kernel/gpio-utils.nix { };
> +
> +  utahfs = callPackage ../applications/networking/utahfs { };

Done. Thak you for the review!
