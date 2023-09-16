From: "ianliu" <ianliu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flashprint: init at 5.7.1
Date: Sat, 16 Sep 2023 11:21:02 +0000
Message-ID: <254428.rc1327948796@nixpkgs.nixlore.dev>
In-Reply-To: <254428.rc1325084065@nixpkgs.nixlore.dev>
References: <254428@nixpkgs.nixlore.dev> <254428.rc1325084065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254428#discussion_r1327948796
X-GitHub-Login: ianliu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/flashprint/default.nix b/pkgs/applications/misc/flashprint/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  version = "5.7.1";
> +
> +in stdenv.mkDerivation {
> +  pname = "flashprint";
> +  inherit version;
> +
> +  src = fetchurl {
> +    url = "http://www.ishare3d.com/3dapp/public/FlashPrint-5/FlashPrint/flashprint5_${version}_amd64.deb";

The AUR package in Arch Linux uses this ishare3d.com URL since 2017, as can be seen here: https://aur.archlinux.org/cgit/aur.git/commit/?h=flashprint&id=b9ab733523c6ec2e38f552ed6a8f7959ddf32942

I'm using this AUR package for 2 years now, and I think it is OK. Wonder what others think.
