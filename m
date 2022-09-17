From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] tandoor-recipes: init at 1.4.1
Date: Sat, 17 Sep 2022 20:16:36 +0000
Message-ID: <191532.rc973624267@nixpkgs.nixlore.dev>
In-Reply-To: <191532.rc973612522@nixpkgs.nixlore.dev>
References: <191532@nixpkgs.nixlore.dev> <191532.rc973612522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191532#discussion_r973624267
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/tandoor-recipes/common.nix b/pkgs/applications/misc/tandoor-recipes/common.nix
> @@ -0,0 +1,23 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "TandoorRecipes";
> +    repo = "recipes";
> +    rev = version;
> +    sha256 = srcSha256;
> +  };
> +

True, I do agree that conforming to what the rest of nixpkgs does has value.

Will do that appropriate changes.
