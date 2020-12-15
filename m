From: "divanorama" <divanorama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] bazel: 3.3.1 -> 3.7.2
Date: Tue, 15 Dec 2020 23:00:58 +0000
Message-ID: <105439.rc543749909@nixpkgs.nixlore.dev>
In-Reply-To: <105439.rc532603607@nixpkgs.nixlore.dev>
References: <105439@nixpkgs.nixlore.dev> <105439.rc532603607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105439#discussion_r543749909
X-GitHub-Login: divanorama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/gvisor/default.nix b/pkgs/applications/virtualization/gvisor/default.nix
> @@ -76,7 +76,7 @@ in buildBazelPackage rec {
>        rm -f "$bazelOut"/java.log "$bazelOut"/java.log.*
>      '';
>  
> -    sha256 = "0myffqywbvqhax995z55jymwnwyxmp13r27kpbc7wb5fk9s4skvr";
> +    sha256 = "033lnznqbw8a5y765prb60k5r7sicjvg63a2h24r2z6qkr2jn70b";

I have a thing based on `bazel query` https://github.com/NixOS/nixpkgs/pull/106984/files#diff-893205af0402e7e262a4b5a6ef1fcdf7ef24bcd798171c72a514fc6f2509b7bcR322
The only issue is it needs bazel, but that's only to run updater script, so no recursion.
