From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coreutils: switch to version 9 for darwin
Date: Sat, 30 Oct 2021 18:13:33 +0000
Message-ID: <143800.rc739682923@nixpkgs.nixlore.dev>
In-Reply-To: <143800.rc739646414@nixpkgs.nixlore.dev>
References: <143800@nixpkgs.nixlore.dev> <143800.rc739646414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143800#discussion_r739682923
X-GitHub-Login: r-burns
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

No, my jx testing was all on linux. I didn't encounter any issues on darwin (that goes for alacritty as well).
