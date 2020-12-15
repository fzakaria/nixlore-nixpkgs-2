From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] bazel: 3.3.1 -> 3.7.2
Date: Tue, 15 Dec 2020 13:17:37 +0000
Message-ID: <105439.rc543332803@nixpkgs.nixlore.dev>
In-Reply-To: <105439.rc532603607@nixpkgs.nixlore.dev>
References: <105439@nixpkgs.nixlore.dev> <105439.rc532603607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105439#discussion_r543332803
X-GitHub-Login: Profpatsch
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

You can see that we do the “correct” approach in a semi-manual fashion for bazel itself, see `src-deps.json` and `update-srcDeps.py`.
