From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flvtool2: remove (broken since 2018)
Date: Tue, 03 Nov 2020 10:24:25 +0000
Message-ID: <102412.rc516561552@nixpkgs.nixlore.dev>
In-Reply-To: <102412.patch.2c233e06d816@nixpkgs.nixlore.dev>
References: <102412@nixpkgs.nixlore.dev> <102412.patch.2c233e06d816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102412#discussion_r516561552
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -3878,8 +3878,6 @@ in
>  
>    flips = callPackage ../tools/compression/flips { };
>  
> -  flvtool2 = callPackage ../tools/video/flvtool2 { };

Could you please add this attribute to `aliases.nix`?
