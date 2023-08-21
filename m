From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] _7zz: 22.01 -> 23.01
Date: Mon, 21 Aug 2023 20:23:41 +0000
Message-ID: <249665.rc1300609042@nixpkgs.nixlore.dev>
In-Reply-To: <249665.patch.f0cd6223f7bb@nixpkgs.nixlore.dev>
References: <249665@nixpkgs.nixlore.dev> <249665.patch.f0cd6223f7bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249665#discussion_r1300609042
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/archivers/7zz/default.nix b/pkgs/tools/archivers/7zz/default.nix
> @@ -120,8 +119,8 @@ stdenv.mkDerivation rec {
>        # and CPP/7zip/Compress/Rar* are unfree with the unRAR license restriction
>        # the unRAR compression code is disabled by default
>        lib.optionals enableUnfree [ unfree ];
> -    maintainers = with maintainers; [ anna328p peterhoeg jk ];
> +    maintainers = with maintainers; [ anna328p eclairevoyant jk peterhoeg ];

Thanks for adding yourself as maintainer!
