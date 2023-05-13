From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swfmill: add -lz to LDFLAGS explicitly
Date: Sat, 13 May 2023 16:49:17 +0000
Message-ID: <231682.rc1193012946@nixpkgs.nixlore.dev>
In-Reply-To: <231682.patch.f4785f6dd79d@nixpkgs.nixlore.dev>
References: <231682@nixpkgs.nixlore.dev> <231682.patch.f4785f6dd79d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231682#discussion_r1193012946
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/video/swfmill/default.nix b/pkgs/tools/video/swfmill/default.nix
> @@ -13,6 +13,7 @@ stdenv.mkDerivation rec {
>  
>    # Fixes build with GCC 6
>    env.NIX_CFLAGS_COMPILE = "-std=c++03";
> +  env.NIX_LDFLAGS = "-lz";

Needs a comment that it can be removed once updated past 0.3.5
