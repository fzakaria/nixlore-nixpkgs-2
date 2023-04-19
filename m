From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libqmi: widen cross support using emulation
Date: Wed, 19 Apr 2023 00:15:46 +0000
Message-ID: <226922.rc1170682440@nixpkgs.nixlore.dev>
In-Reply-To: <226922.patch.7cb210ff6b3a@nixpkgs.nixlore.dev>
References: <226922@nixpkgs.nixlore.dev> <226922.patch.7cb210ff6b3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226922#discussion_r1170682440
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libqmi/default.nix b/pkgs/development/libraries/libqmi/default.nix
> @@ -12,19 +12,20 @@
> [...]
>  }:
>  
>  stdenv.mkDerivation rec {
>    pname = "libqmi";
>    version = "1.32.2";
>  
> -  outputs = [ "out" "dev" ]
> -    ++ lib.optionals (stdenv.buildPlatform == stdenv.hostPlatform) [ "devdoc" ];

the ordering was correct https://github.com/jtojnar/nixpkgs-hammering/blob/main/explanations/attribute-ordering.md
