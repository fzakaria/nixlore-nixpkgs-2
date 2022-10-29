From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] lua-packages.nix: use makeScopeWithSplicing
Date: Sat, 29 Oct 2022 15:14:11 +0000
Message-ID: <187934.rc1008715622@nixpkgs.nixlore.dev>
In-Reply-To: <187934.rc1008685665@nixpkgs.nixlore.dev>
References: <187934@nixpkgs.nixlore.dev> <187934.rc1008685665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187934#discussion_r1008715622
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

https://github.com/NixOS/nixpkgs/pull/187934/files#diff-35f4c5efaf7399f1786c1fc3092fc48092d41c15b10467997d84ac1e27ff9055R18
It's still a scoped callPackage but now from passthruFun

Post what's broken now and I will take a look
