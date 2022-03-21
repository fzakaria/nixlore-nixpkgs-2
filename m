From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/testing: restrict arguments to makeTest
Date: Mon, 21 Mar 2022 21:30:24 +0000
Message-ID: <164660.rc831560025@nixpkgs.nixlore.dev>
In-Reply-To: <164660.rc829619219@nixpkgs.nixlore.dev>
References: <164660@nixpkgs.nixlore.dev> <164660.rc829619219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164660#discussion_r831560025
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/without-nix.nix b/nixos/tests/without-nix.nix
> @@ -4,12 +4,6 @@ import ./make-test-python.nix ({ lib, ... }: {
> [...]
>    };
>  
> -  nixpkgs.overlays = [
> -    (self: super: {
> -      nix = throw "don't want to use this";
> -    })
> -  ];
> -

Got nerd-sniped and fixed it.
