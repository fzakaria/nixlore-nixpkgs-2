From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xp-pen-drivers-deco-01-v2: fix src style
Date: Sun, 02 Oct 2022 15:25:47 +0000
Message-ID: <193947.rc985255392@nixpkgs.nixlore.dev>
In-Reply-To: <193947.patch.09be19455919@nixpkgs.nixlore.dev>
References: <193947@nixpkgs.nixlore.dev> <193947.patch.09be19455919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193947#discussion_r985255392
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/xp-pen-drivers/deco-01-v2/default.nix b/pkgs/os-specific/linux/xp-pen-drivers/deco-01-v2/default.nix
> @@ -24,8 +24,7 @@ stdenv.mkDerivation rec {
>  
>    src = fetchzip {
>      url = "https://www.xp-pen.com/download/file/id/1936/pid/440/ext/gz.html#.tar.gz";
> -    name = "xp-pen-deco-01-v2-driver-${version}.tar.gz";

The name is used here to make the store path name nicer. The default one will be something like `gz.html#.tar.gz`
