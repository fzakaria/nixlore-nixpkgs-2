From: "avdv" <avdv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] bazel: 3.3.1 -> 3.7.2
Date: Mon, 30 Nov 2020 14:02:34 +0000
Message-ID: <105439.rc532618193@nixpkgs.nixlore.dev>
In-Reply-To: <105439.rc532603607@nixpkgs.nixlore.dev>
References: <105439@nixpkgs.nixlore.dev> <105439.rc532603607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105439#discussion_r532618193
X-GitHub-Login: avdv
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

I guess that would be nice, but I don't know how to achieve it..
