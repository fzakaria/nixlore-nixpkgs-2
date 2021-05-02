From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgs/top-level: init expression for haskell-updates jobset
Date: Sun, 02 May 2021 08:05:11 +0000
Message-ID: <121407.rc624651829@nixpkgs.nixlore.dev>
In-Reply-To: <121407.rc624644269@nixpkgs.nixlore.dev>
References: <121407@nixpkgs.nixlore.dev> <121407.rc624644269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121407#discussion_r624651829
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/release-haskell.nix b/pkgs/top-level/release-haskell.nix
> @@ -0,0 +1,206 @@
> +/*
> +  Test like this:
> +  $ hydra-eval-jobs -I . pkgs/top-level/release-haskell.nix

Sure, I can expand the comment. You need `hydra-eval-jobs` from `hydra-unstable` and all the command does is print a jobset description in JSON format to `stdout`.
