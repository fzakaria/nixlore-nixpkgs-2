From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgs/top-level: init expression for haskell-updates jobset
Date: Mon, 03 May 2021 09:03:16 +0000
Message-ID: <121407.rc624963279@nixpkgs.nixlore.dev>
In-Reply-To: <121407.rc624680904@nixpkgs.nixlore.dev>
References: <121407@nixpkgs.nixlore.dev> <121407.rc624680904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121407#discussion_r624963279
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/release-haskell.nix b/pkgs/top-level/release-haskell.nix
> @@ -0,0 +1,209 @@
> [...]
> +      tweet-hs
> +      update-nix-fetchgit
> +      uuagc
> +      wstunnel
> +      ;
> +
> +    gitAndTools.git-annex = pkgsPlatforms.gitAndTools.git-annex;
> +  } // versionedCompilerJobs {

I've elaborated on this a bit in a comment. I think what warrants inclusion will become clearer in the future, as we may want to expand the list of packages there.
