From: "srid" <srid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixci: 0.1.3 -> 0.2.0
Date: Mon, 16 Oct 2023 17:39:07 +0000
Message-ID: <254996.rc1361039155@nixpkgs.nixlore.dev>
In-Reply-To: <254996.rc1361035080@nixpkgs.nixlore.dev>
References: <254996@nixpkgs.nixlore.dev> <254996.rc1361035080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254996#discussion_r1361039155
X-GitHub-Login: srid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -597,8 +597,6 @@ with pkgs;
>  
>    dec-decode = callPackage ../development/tools/dec-decode { };
>  
> -  devour-flake = callPackage ../tools/nix/devour-flake { };

@SuperSandro2000 Note that I _removed_ (not added) `devour-flake` entirely in this PR (it is no longer necessary). What change are you proposing here exactly?
