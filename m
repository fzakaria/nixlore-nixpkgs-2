From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.ack: 3.5.0 -> 3.6.0
Date: Mon, 29 Aug 2022 16:47:18 +0000
Message-ID: <188823.rc957568398@nixpkgs.nixlore.dev>
In-Reply-To: <188823.patch.cdc61e0bf863@nixpkgs.nixlore.dev>
References: <188823@nixpkgs.nixlore.dev> <188823.patch.cdc61e0bf863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188823#discussion_r957568398
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -89,14 +89,13 @@ let
>    */
>    makeFullPerlPath = deps: makePerlPath (lib.misc.closePropagation deps);
>  
> -

Please avoid unrelated whitespace changes
