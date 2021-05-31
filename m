From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dconf2nix: 0.0.7 -> 0.0.8
Date: Mon, 31 May 2021 09:54:12 +0000
Message-ID: <124398.rc642368082@nixpkgs.nixlore.dev>
In-Reply-To: <124398.rc638953468@nixpkgs.nixlore.dev>
References: <124398@nixpkgs.nixlore.dev> <124398.rc638953468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124398#discussion_r642368082
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/haskell/dconf2nix/dconf2nix.nix b/pkgs/development/tools/haskell/dconf2nix/dconf2nix.nix
> @@ -1,13 +1,13 @@
> [...]
> +, optparse-applicative, parsec, template-haskell, text
>  }:
>  mkDerivation {
>    pname = "dconf2nix";
> -  version = "0.0.7";
> +  version = "0.0.8";
>    src = fetchgit {
>      url = "https://github.com/gvolpe/dconf2nix.git";

There is a time and place to do things.

If the PR is just a simple version bump, what the contributor cares about is getting the newer version in. It's demotivating when code reviews expand the scope of a PR and delays the merge.

A good metric is to ask yourself if the submitted code is better than the previous code.

You're also right, it would be best if `fetchFromGitHub` and the git tag were being used. For that, the best thing would be to talk to the Haskell team to see if they can add a proper heuristic to cabal2nix.
