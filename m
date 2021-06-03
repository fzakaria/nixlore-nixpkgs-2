From: "redvers" <redvers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ponyc: 0.38.3 -> 0.41.1
Date: Thu, 03 Jun 2021 19:25:07 +0000
Message-ID: <125432.rc645068448@nixpkgs.nixlore.dev>
In-Reply-To: <125432.rc644886331@nixpkgs.nixlore.dev>
References: <125432@nixpkgs.nixlore.dev> <125432.rc644886331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125432#discussion_r645068448
X-GitHub-Login: redvers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ponyc/default.nix b/pkgs/development/compilers/ponyc/default.nix
> @@ -24,9 +24,9 @@ stdenv.mkDerivation (rec {
> [...]
>  
>    ponygbenchmark = fetchurl {
> -    url = "https://github.com/google/benchmark/archive/v1.5.0.tar.gz";
> -    sha256 = "06i2cr4rj126m1zfz0x1rbxv1mw1l7a11mzal5kqk56cdrdicsiw";
> -    name = "v1.5.0.tar.gz";
> +    url = "https://github.com/google/benchmark/archive/v1.5.2.tar.gz";
> +    sha256 = "033hgsc76bcii1gwd8hdc7z1iqdnggk4f8cq0hzh98dsjsvxmjyw";
> +    name = "v1.5.2.tar.gz";

Ah, because name: isn't used I'm guessing?

If that's the case I can also remove the one on L108.

I'll update both of those and push - thanks.
