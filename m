From: "cpu" <cpu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ldmud: init at 3.6.6
Date: Sat, 10 Sep 2022 19:07:56 +0000
Message-ID: <190682.rc967691808@nixpkgs.nixlore.dev>
In-Reply-To: <190682.rc967686837@nixpkgs.nixlore.dev>
References: <190682@nixpkgs.nixlore.dev> <190682.rc967686837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190682#discussion_r967691808
X-GitHub-Login: cpu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/ldmud/default.nix b/pkgs/games/ldmud/default.nix
> @@ -0,0 +1,107 @@
> [...]
> +  # and uses a small wrapper script, `src/autogen.sh` to process it. This script
> +  # checks if autoconf is installed and either runs it and copies the generated
> +  # files to the src root, or it copies pre-generated vendored copies to the src
> +  # root.
> +  #
> +  # We always have autoconf and a nice stdenv autoreconfHook we can use, but only
> +  # when configure.ac is in the expected place in the srcroot. Symlink to the
> +  # rescue.

Definitely.
