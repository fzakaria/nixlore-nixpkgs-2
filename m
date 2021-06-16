From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging] perl: 5.32.1 -> 5.34.0
Date: Wed, 16 Jun 2021 15:16:59 +0000
Message-ID: <126962.rc652792605@nixpkgs.nixlore.dev>
In-Reply-To: <126962.rc652285922@nixpkgs.nixlore.dev>
References: <126962@nixpkgs.nixlore.dev> <126962.rc652285922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126962#discussion_r652792605
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -18932,14 +18932,14 @@ in
>    ### DEVELOPMENT / PERL MODULES
>  
>    perlInterpreters = callPackages ../development/interpreters/perl {};
> -  inherit (perlInterpreters) perl530 perl532 perldevel;
> +  inherit (perlInterpreters) perl532 perl534 perldevel;
>  
> -  perl530Packages = recurseIntoAttrs perl530.pkgs;

Hm, I don't think so. If someone uses `perl530` rather than `perl` they would expect to get 5.30.x?
