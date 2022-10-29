From: "Shados" <Shados@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] lua-packages.nix: use makeScopeWithSplicing
Date: Sat, 29 Oct 2022 11:38:43 +0000
Message-ID: <187934.rc1008685665@nixpkgs.nixlore.dev>
In-Reply-To: <187934.patch.39571bd6fa6d@nixpkgs.nixlore.dev>
References: <187934@nixpkgs.nixlore.dev> <187934.patch.39571bd6fa6d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187934#discussion_r1008685665
X-GitHub-Login: Shados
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

@Artturin this previously made a scoped `callPackage` available, which was useful for defining lua `packageOverrides`. Was dropping it intentional...?
