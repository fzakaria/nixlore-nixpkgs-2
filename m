From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go_1_21: bootstrap from 1.21
Date: Tue, 29 Aug 2023 16:47:12 +0000
Message-ID: <246935.rc1309103962@nixpkgs.nixlore.dev>
In-Reply-To: <246935.rc1299442178@nixpkgs.nixlore.dev>
References: <246935@nixpkgs.nixlore.dev> <246935.rc1299442178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246935#discussion_r1309103962
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/go/1.21.nix b/pkgs/development/compilers/go/1.21.nix
> @@ -17,8 +17,8 @@
>  }:
>  
>  let
> -  useGccGoBootstrap = stdenv.buildPlatform.isMusl || stdenv.buildPlatform.isRiscV;

Totally missed this. It's nice that we now have a binary bootstrap seed 👍
