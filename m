From: "herberteuler" <herberteuler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Mathematica: refactored
Date: Fri, 13 May 2022 11:50:08 +0000
Message-ID: <172136.rc872315405@nixpkgs.nixlore.dev>
In-Reply-To: <172136.rc872215752@nixpkgs.nixlore.dev>
References: <172136@nixpkgs.nixlore.dev> <172136.rc872215752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172136#discussion_r872315405
X-GitHub-Login: herberteuler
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

Fixed
