From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ponyc: 0.38.3 -> 0.41.1
Date: Fri, 04 Jun 2021 08:30:32 +0000
Message-ID: <125432.rc645391714@nixpkgs.nixlore.dev>
In-Reply-To: <125432.patch.ed22a2a78dba@nixpkgs.nixlore.dev>
References: <125432@nixpkgs.nixlore.dev> <125432.patch.ed22a2a78dba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125432#discussion_r645391714
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ponyc/default.nix b/pkgs/development/compilers/ponyc/default.nix
> @@ -24,32 +24,31 @@ stdenv.mkDerivation (rec {
>    };
>  
>    ponygbenchmark = fetchurl {
> -    url = "https://github.com/google/benchmark/archive/v1.5.0.tar.gz";
> -    sha256 = "06i2cr4rj126m1zfz0x1rbxv1mw1l7a11mzal5kqk56cdrdicsiw";
> -    name = "v1.5.0.tar.gz";
> +    url = "https://github.com/google/benchmark/archive/v1.5.2.tar.gz";

This version number should be substituted together with ...
