From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Mathematica: refactored
Date: Fri, 13 May 2022 10:05:39 +0000
Message-ID: <172136.rc872215752@nixpkgs.nixlore.dev>
In-Reply-To: <172136.patch.df3b41bb2ee7@nixpkgs.nixlore.dev>
References: <172136@nixpkgs.nixlore.dev> <172136.patch.df3b41bb2ee7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172136#discussion_r872215752
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -32926,10 +32926,28 @@ with pkgs;
> [...]
> +
> +  mathematica9 = callPackage ../applications/science/math/mathematica {
> +    inherit callPackage;
> +    version = "9";
> +  };
> +
> +  mathematica10 = callPackage ../applications/science/math/mathematica {
> +    inherit callPackage;

Isn't it the same top-level `callPackage`? Then it's propagated automatically, without the `inherit`?
