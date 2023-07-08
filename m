From: "rgrunbla" <rgrunbla@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ns-3: v35 -> v39
Date: Sat, 08 Jul 2023 06:52:57 +0000
Message-ID: <242131.rc1257100384@nixpkgs.nixlore.dev>
In-Reply-To: <242131.patch.bf9706450b12@nixpkgs.nixlore.dev>
References: <242131@nixpkgs.nixlore.dev> <242131.patch.bf9706450b12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242131#discussion_r1257100384
X-GitHub-Login: rgrunbla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/networking/ns-3/default.nix b/pkgs/development/libraries/science/networking/ns-3/default.nix
> @@ -1,76 +1,104 @@
> [...]
>  
> -# can take a long time, generates > 30000 images/graphs
> +  # can take a long time, generates > 30000 images/graphs
>  , enableDoxygen ? false
>  
> -# e.g. "optimized" or "debug". If not set, use default one
> +  # e.g. "optimized" or "debug". If not set, use default one
>  , build_profile ? null

This flag seems unused.
