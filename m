From: "evanjs" <evanjs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.hydrus: init at 413
Date: Sun, 18 Oct 2020 22:29:10 +0000
Message-ID: <101034.rc507227769@nixpkgs.nixlore.dev>
In-Reply-To: <101034.rc507223845@nixpkgs.nixlore.dev>
References: <101034@nixpkgs.nixlore.dev> <101034.rc507223845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101034#discussion_r507227769
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -2796,6 +2796,13 @@ in {
>  
>    hydra-check = callPackage ../development/python-modules/hydra-check { };
>  
> +  hydrus = pkgs.libsForQt5.callPackage ../development/python-modules/hydrus {

I was wondering the same thing.
Wasn't sure if it would be better under there or `servers`, etc.
