From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] lua-packages.nix: use makeScopeWithSplicing
Date: Thu, 03 Nov 2022 21:55:27 +0000
Message-ID: <187934.rc1013432442@nixpkgs.nixlore.dev>
In-Reply-To: <187934.rc1008685665@nixpkgs.nixlore.dev>
References: <187934@nixpkgs.nixlore.dev> <187934.rc1008685665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187934#discussion_r1013432442
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/lua-packages.nix b/pkgs/top-level/lua-packages.nix
> @@ -5,140 +5,123 @@
> [...]
> +
> +self:
>  
>  let
> -  packages = (self:
> -
> -    let
> -      callPackage = pkgs.newScope self;

change `super.` to `self.`
