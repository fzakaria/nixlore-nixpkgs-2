From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Kent: add headers to the package
Date: Tue, 18 Apr 2023 14:38:26 +0000
Message-ID: <223411.rc1170141117@nixpkgs.nixlore.dev>
In-Reply-To: <223411.rc1168008556@nixpkgs.nixlore.dev>
References: <223411@nixpkgs.nixlore.dev> <223411.rc1168008556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223411#discussion_r1170141117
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

it is probably the best to use relative paths or cd before copying that the files are in the current directory
