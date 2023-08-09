From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.polars: 0.17.11 -> 0.18.0 + unmark broken on aarch64-linux
Date: Wed, 09 Aug 2023 21:58:26 +0000
Message-ID: <237495.rc1289248653@nixpkgs.nixlore.dev>
In-Reply-To: <237495.rc1289246814@nixpkgs.nixlore.dev>
References: <237495@nixpkgs.nixlore.dev> <237495.rc1289246814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237495#discussion_r1289248653
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/polars/default.nix b/pkgs/development/python-modules/polars/default.nix
> @@ -66,7 +64,6 @@ buildPythonPackage {
>    # ];
>  
>    meta = with lib; {
> -    broken = (stdenv.isLinux && stdenv.isAarch64);

It did build on all platforms.  It's probably something from recent staging-next merge. I'll have a look at it today
