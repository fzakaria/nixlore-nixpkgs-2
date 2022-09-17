From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] tandoor-recipes: init at 1.4.1
Date: Sat, 17 Sep 2022 19:18:18 +0000
Message-ID: <191532.rc973619184@nixpkgs.nixlore.dev>
In-Reply-To: <191532.rc973612522@nixpkgs.nixlore.dev>
References: <191532@nixpkgs.nixlore.dev> <191532.rc973612522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191532#discussion_r973619184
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

I kept them in the `let ... in` block to group together the lines that would be modified by the update script.

I think it is neater that way.
