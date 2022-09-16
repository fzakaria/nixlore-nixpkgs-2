From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] tandoor-recipes: init at 1.4.1
Date: Fri, 16 Sep 2022 17:59:57 +0000
Message-ID: <191532.rc973271217@nixpkgs.nixlore.dev>
In-Reply-To: <191532.patch.6a1359e4a236@nixpkgs.nixlore.dev>
References: <191532@nixpkgs.nixlore.dev> <191532.patch.6a1359e4a236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191532#discussion_r973271217
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/tandoor-recipes/common.nix b/pkgs/applications/misc/tandoor-recipes/common.nix
> @@ -0,0 +1,23 @@
> [...]
> +    rev = version;
> +    sha256 = srcSha256;
> +  };
> +
> +
> +  meta = with lib; {
> +    homepage = "https://tandoor.dev/";
> +    license = licenses.agpl3Only; # FIXME: sure about that?

Would like a final word on this, see [this issue](https://github.com/TandoorRecipes/recipes/issues/238) for a discussion about licensing.
