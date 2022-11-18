From: "RealTirex" <RealTirex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdp-tools: 1.2.6 -> 1.2.8
Date: Fri, 18 Nov 2022 11:14:16 +0000
Message-ID: <201688.rc1026317773@nixpkgs.nixlore.dev>
In-Reply-To: <201688.patch.7f640597e6c4@nixpkgs.nixlore.dev>
References: <201688@nixpkgs.nixlore.dev> <201688.patch.7f640597e6c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201688#discussion_r1026317773
X-GitHub-Login: RealTirex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/xdp-tools/default.nix b/pkgs/tools/networking/xdp-tools/default.nix
> @@ -74,7 +66,7 @@ stdenv.mkDerivation rec {
>      homepage = "https://github.com/xdp-project/xdp-tools";
>      description = "Library and utilities for use with XDP";
>      license = with licenses; [ gpl2 lgpl21 bsd2 ];
> -    maintainers = with maintainers; [ tirex vcunat ];
> +    maintainers = with maintainers; [ tirex vcunat vifino];

no space at the end looks a bit ugly
