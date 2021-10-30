From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coreutils: switch to version 9 for darwin
Date: Sat, 30 Oct 2021 12:41:24 +0000
Message-ID: <143800.rc739650410@nixpkgs.nixlore.dev>
In-Reply-To: <143800.rc739646414@nixpkgs.nixlore.dev>
References: <143800@nixpkgs.nixlore.dev> <143800.rc739646414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143800#discussion_r739650410
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -4239,13 +4239,7 @@ with pkgs;
>  
>    cpcfs = callPackage ../tools/filesystems/cpcfs { };
>  
> -  # coreutils 9 messes up some binary format on darwin
> -  # https://github.com/NixOS/nixpkgs/pull/141684
> -  # test by trying to build alacritty for example

r-burns was saying `jx` was the fastest one for him.
My machine is quite old, it still took me 6 hours I think.
If you leave it overnight, it should be fine.
I made sure by also testing `alacritty`.
