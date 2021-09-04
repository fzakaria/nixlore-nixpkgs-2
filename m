From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nimpackages / buildNimPackage
Date: Sat, 04 Sep 2021 10:07:19 +0000
Message-ID: <136489.rc702265237@nixpkgs.nixlore.dev>
In-Reply-To: <136489.rc702265182@nixpkgs.nixlore.dev>
References: <136489@nixpkgs.nixlore.dev> <136489.rc702265182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136489#discussion_r702265237
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -12055,6 +12055,7 @@ with pkgs;
>  
>    inherit (callPackages ../development/compilers/nim { })
>      nim-unwrapped nimble-unwrapped nim;
> +  nimPackages = recurseIntoAttrs nim.pkgs;

ah sorry it is one.
