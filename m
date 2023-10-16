From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {,nixos/}rkvm: init
Date: Mon, 16 Oct 2023 12:10:47 +0000
Message-ID: <250792.rc1360561292@nixpkgs.nixlore.dev>
In-Reply-To: <250792.rc1360554957@nixpkgs.nixlore.dev>
References: <250792@nixpkgs.nixlore.dev> <250792.rc1360554957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250792#discussion_r1360561292
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -12446,6 +12446,8 @@ with pkgs;
>  
>    rkflashtool = callPackage ../tools/misc/rkflashtool { };
>  
> +  rkvm = callPackage ../tools/misc/rkvm { };

This should not be a blocker.  IIRC, there will be tree-wide PR for these things.
