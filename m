From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib: Add find and findSuffix to lib.filesystem
Date: Fri, 26 Aug 2022 12:51:12 +0000
Message-ID: <188354.rc956010368@nixpkgs.nixlore.dev>
In-Reply-To: <188354.rc956008423@nixpkgs.nixlore.dev>
References: <188354@nixpkgs.nixlore.dev> <188354.rc956008423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188354#discussion_r956010368
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/filesystem.nix b/lib/filesystem.nix
> @@ -54,4 +54,44 @@
> [...]
> +  # Returns:
> +  #  [
> +  #   "/nix/store/p5vg4rdba95snvxd7p0km695jnm8vvwh-glibc-2.35-163-dev/include/protocols/routed.h"
> +  #   "/nix/store/p5vg4rdba95snvxd7p0km695jnm8vvwh-glibc-2.35-163-dev/include/protocols/rwhod.h"
> +  #   "/nix/store/p5vg4rdba95snvxd7p0km695jnm8vvwh-glibc-2.35-163-dev/include/protocols/talkd.h"
> +  #   "/nix/store/p5vg4rdba95snvxd7p0km695jnm8vvwh-glibc-2.35-163-dev/include/protocols/timed.h"
> +  # ]
> +  findSuffix = suffix: dir: (builtins.filter

See the above resolved conversation https://github.com/NixOS/nixpkgs/pull/188354#discussion_r955759338, I do not believe that it's right to force regexp when suffixes are fine for a lot of cases.
