From: "algorithmiker" <algorithmiker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.ack: 3.5.0 -> 3.6.0
Date: Tue, 30 Aug 2022 13:23:20 +0000
Message-ID: <188823.rc958476468@nixpkgs.nixlore.dev>
In-Reply-To: <188823.rc957568398@nixpkgs.nixlore.dev>
References: <188823@nixpkgs.nixlore.dev> <188823.rc957568398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188823#discussion_r958476468
X-GitHub-Login: algorithmiker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -89,14 +89,13 @@ let
>    */
>    makeFullPerlPath = deps: makePerlPath (lib.misc.closePropagation deps);
>  
> -

See https://github.com/NixOS/nixpkgs/pull/188968
