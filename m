From: "erdnaxe" <erdnaxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xp-pen-drivers-deco-01-v2: fix src style
Date: Mon, 03 Oct 2022 15:58:19 +0000
Message-ID: <193947.rc985968113@nixpkgs.nixlore.dev>
In-Reply-To: <193947.rc985255392@nixpkgs.nixlore.dev>
References: <193947@nixpkgs.nixlore.dev> <193947.rc985255392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193947#discussion_r985968113
X-GitHub-Login: erdnaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/xp-pen-drivers/deco-01-v2/default.nix b/pkgs/os-specific/linux/xp-pen-drivers/deco-01-v2/default.nix
> @@ -24,8 +24,7 @@ stdenv.mkDerivation rec {
>  
>    src = fetchzip {
>      url = "https://www.xp-pen.com/download/file/id/1936/pid/440/ext/gz.html#.tar.gz";
> -    name = "xp-pen-deco-01-v2-driver-${version}.tar.gz";

Ok! Thank you for the explaination.
