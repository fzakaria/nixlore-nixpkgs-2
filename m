From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rocmPackages: rpp, mivisionx, meta package sets
Date: Wed, 11 Oct 2023 14:05:41 +0000
Message-ID: <260299.rc1355067786@nixpkgs.nixlore.dev>
In-Reply-To: <260299.r1671329991@nixpkgs.nixlore.dev>
References: <260299@nixpkgs.nixlore.dev> <260299.r1671329991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260299#discussion_r1355067786
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/rapidjson/git.nix b/pkgs/development/libraries/rapidjson/git.nix
> @@ -0,0 +1,50 @@
> [...]
> +  version = "unstable-2023-09-28";
> +
> +  src = fetchFromGitHub {
> +    owner = "Tencent";
> +    repo = "rapidjson";
> +    rev = "f9d53419e912910fd8fa57d5705fa41425428c35";
> +    hash = "sha256-rl7iy14jn1K2I5U2DrcZnoTQVEGEDKlxmdaOCF/3hfY=";
> +  };

I was confused by the owner here being `Tencent`, but on the other drv being `miloyip`. Could you update the other (i.e. `rapidjason/default.nix`) to use the Tencent repo as well?

They point to the same thing, since `miloyip` moved it to `Tencent` AFAICT.
