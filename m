From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Kent: add headers to the package
Date: Sun, 16 Apr 2023 19:38:54 +0000
Message-ID: <223411.rc1168008556@nixpkgs.nixlore.dev>
In-Reply-To: <223411.patch.e027a5d8368a@nixpkgs.nixlore.dev>
References: <223411@nixpkgs.nixlore.dev> <223411.patch.e027a5d8368a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223411#discussion_r1168008556
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/kent/default.nix b/pkgs/applications/science/biology/kent/default.nix
> @@ -53,6 +53,7 @@ stdenv.mkDerivation rec {
>  
>      cp ../lib/x86_64/jkOwnLib.a $NIX_BUILD_TOP/lib
>      cp ../lib/x86_64/jkweb.a $NIX_BUILD_TOP/lib
> +    cp -r ../inc  $NIX_BUILD_TOP/

Please avoid using NIX_BUILD_TOP
