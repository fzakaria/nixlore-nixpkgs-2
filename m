From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgs/top-level: init expression for haskell-updates jobset
Date: Sun, 02 May 2021 07:06:22 +0000
Message-ID: <121407.rc624644269@nixpkgs.nixlore.dev>
In-Reply-To: <121407.patch.233682cf1e5b@nixpkgs.nixlore.dev>
References: <121407@nixpkgs.nixlore.dev> <121407.patch.233682cf1e5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121407#discussion_r624644269
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/release-haskell.nix b/pkgs/top-level/release-haskell.nix
> @@ -0,0 +1,206 @@
> +/*
> +  Test like this:
> +  $ hydra-eval-jobs -I . pkgs/top-level/release-haskell.nix

Would you be able to expand on this slightly?  For instance, what package is `hydra-eval-jobs` provided by?

On my NixOS system, `command-not-found` tells me that `hydra-eval-jobs` is provided by both the `hydra-migration` and `hydra-unstable` derivations.

Also, does this `hydra-eval-jobs` command kick off an actual job on Hydra?  Or does this just compile everything locally?
