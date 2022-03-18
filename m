From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/testing: restrict arguments to makeTest
Date: Fri, 18 Mar 2022 00:57:26 +0000
Message-ID: <164660.rc829619219@nixpkgs.nixlore.dev>
In-Reply-To: <164660.patch.eb8b70c020e6@nixpkgs.nixlore.dev>
References: <164660@nixpkgs.nixlore.dev> <164660.patch.eb8b70c020e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164660#discussion_r829619219
X-GitHub-Login: ncfavier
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

@Ericson2314 note that the test fails if I add this to the actual machine configuration.
