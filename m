From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixci: 0.1.3 -> 0.2.0
Date: Mon, 16 Oct 2023 17:36:16 +0000
Message-ID: <254996.rc1361035080@nixpkgs.nixlore.dev>
In-Reply-To: <254996.patch.61f9f97d9a7f@nixpkgs.nixlore.dev>
References: <254996@nixpkgs.nixlore.dev> <254996.patch.61f9f97d9a7f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254996#discussion_r1361035080
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -597,8 +597,6 @@ with pkgs;
>  
>    dec-decode = callPackage ../development/tools/dec-decode { };
>  
> -  devour-flake = callPackage ../tools/nix/devour-flake { };

Shouldn't this get an alias entry?
