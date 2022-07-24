From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tinycc: fix for darwin
Date: Sun, 24 Jul 2022 15:48:39 +0000
Message-ID: <181990.rc928277535@nixpkgs.nixlore.dev>
In-Reply-To: <181990.rc928276628@nixpkgs.nixlore.dev>
References: <181990@nixpkgs.nixlore.dev> <181990.rc928276628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181990#discussion_r928277535
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/tinycc/default.nix b/pkgs/development/compilers/tinycc/default.nix
> @@ -1,50 +1,31 @@
> [...]
>    nativeBuildInputs = [
> -    copyPkgconfigItems
>      perl
>      texinfo
>      which
>    ];
>  
> -  pkgconfigItems = [

I think this was dropped in a bad rebase since im not familiar with this chunk of code...
Ill need to add it back in and check
