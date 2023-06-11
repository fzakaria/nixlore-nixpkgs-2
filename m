From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: add alderlake support
Date: Sun, 11 Jun 2023 13:41:55 +0000
Message-ID: <237167.rc1225817880@nixpkgs.nixlore.dev>
In-Reply-To: <237167.rc1225799419@nixpkgs.nixlore.dev>
References: <237167@nixpkgs.nixlore.dev> <237167.rc1225799419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237167#discussion_r1225817880
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/architectures.nix b/lib/systems/architectures.nix
> @@ -55,6 +56,7 @@ rec {
>      cascadelake    = [ "skylake-avx512" ] ++ inferiors.cannonlake;
>      cooperlake     = [ "cascadelake"    ] ++ inferiors.cascadelake;
>      tigerlake      = [ "icelake-server" ] ++ inferiors.icelake-server;
> +    alderlake      = [ "syklake"        ] ++ inferiors.tigerlake;

Typos often create bugs but that's the cool thing about code review: More people looking at the code before it's shipped, so these typos are more likely to be caught. Less pressure for the author to make things perfect too.
