From: "evanjs" <evanjs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.hydrus: init at 413
Date: Mon, 19 Oct 2020 01:36:13 +0000
Message-ID: <101034.rc507327640@nixpkgs.nixlore.dev>
In-Reply-To: <101034.rc507223845@nixpkgs.nixlore.dev>
References: <101034@nixpkgs.nixlore.dev> <101034.rc507223845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101034#discussion_r507327640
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

Settled on the initially suggested `pkgs/applications/graphics`
