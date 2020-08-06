From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] antimicro 2.3 -> antimicroX 3.0
Date: Thu, 06 Aug 2020 15:02:28 +0000
Message-ID: <91776.rc466478238@nixpkgs.nixlore.dev>
In-Reply-To: <91776.patch.1e6f11a2d0ec@nixpkgs.nixlore.dev>
References: <91776@nixpkgs.nixlore.dev> <91776.patch.1e6f11a2d0ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91776#discussion_r466478238
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -25026,7 +25026,7 @@ in
>  
>    android-file-transfer = libsForQt5.callPackage ../tools/filesystems/android-file-transfer { };
>  
> -  antimicro = libsForQt5.callPackage ../tools/misc/antimicro { };

Please add the `antimicro` attribute to `pkgs/top-level/aliases.nix` with a message pointing people to `antimicroX`. You can see the file for other examples.
