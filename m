From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] UEFI cross: don't overthink it
Date: Thu, 27 Apr 2023 10:30:27 +0000
Message-ID: <228374.rc1178958446@nixpkgs.nixlore.dev>
In-Reply-To: <228374.patch.9fa63d3756cc@nixpkgs.nixlore.dev>
References: <228374@nixpkgs.nixlore.dev> <228374.patch.9fa63d3756cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228374#discussion_r1178958446
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -20400,7 +20401,6 @@ with pkgs;
>      else if name == "nblibc" then targetPackages.netbsdCross.libc or netbsdCross.libc
>      else if name == "wasilibc" then targetPackages.wasilibc or wasilibc
>      else if name == "relibc" then targetPackages.relibc or relibc
> -    else if stdenv.targetPlatform.isGhcjs then null

Was this deletion accidental?  Seems unrelated.
