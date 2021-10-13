From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flashrom: Add support for Segger J-Link devices
Date: Wed, 13 Oct 2021 17:57:18 +0000
Message-ID: <140902.rc728319352@nixpkgs.nixlore.dev>
In-Reply-To: <140902.rc727465678@nixpkgs.nixlore.dev>
References: <140902@nixpkgs.nixlore.dev> <140902.rc727465678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140902#discussion_r728319352
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/flashrom/default.nix b/pkgs/tools/misc/flashrom/default.nix
> @@ -19,29 +19,29 @@ stdenv.mkDerivation rec {
>      sha256 = "0ax4kqnh7kd3z120ypgp73qy1knz47l6qxsqzrfkd97mh5cdky71";
>    };
>  
> +  nativeBuildInputs = [ pkg-config installShellFiles ];
> +  buildInputs = [ libftdi1 libusb1 ]
> +    ++ lib.optional (!gcc9Stdenv.isAarch64) pciutils

thanks
