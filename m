From: "michaelCTS" <michaelCTS@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Init: chromium darwin
Date: Wed, 19 Jul 2023 07:28:38 +0000
Message-ID: <244152.rc1267657229@nixpkgs.nixlore.dev>
In-Reply-To: <244152.rc1267080772@nixpkgs.nixlore.dev>
References: <244152@nixpkgs.nixlore.dev> <244152.rc1267080772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244152#discussion_r1267657229
X-GitHub-Login: michaelCTS
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/make-darwin-app/default.nix b/pkgs/build-support/make-darwin-app/default.nix
> @@ -0,0 +1,74 @@
> [...]
> +  version,
> +  /** a nix path or derivation to be used as mkDerivation.src */
> +  src,
> +  /** is src a .dmg .
> +    * These contain multiple folders after extraction
> +    * which requires special treatment in the unpackPhase
> +    */
> +  isDmg ? false,

That's a good suggestion which be an improvement for another PR. I'd like to keep this PR as small a possible without too many possible code paths and thus opportunities for things to go wrong.

I'll add a TODO in the comment for the next person who would like to improve something.
