From: "evanjs" <evanjs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cht-sh: unstable-2019-08-06 -> unstable-2020-08-06
Date: Wed, 09 Sep 2020 13:21:34 +0000
Message-ID: <97539.rc485605803@nixpkgs.nixlore.dev>
In-Reply-To: <97539.rc485600011@nixpkgs.nixlore.dev>
References: <97539@nixpkgs.nixlore.dev> <97539.rc485600011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97539#discussion_r485605803
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/cht.sh/default.nix b/pkgs/tools/misc/cht.sh/default.nix
> @@ -9,15 +9,15 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "chubin";
>      repo = "cheat.sh";
> -    rev = "f507ba51d6bc1ae6c7df808cadbe4f8603951b6b";
> -    sha256 = "0r7x9a3qzzkbd1m5zdlkpmhx0p7b7ja42190s7fidls3dsm710g0";
> +    rev = "9f99bec1f0293e84d6d8a990a1940c1422e3b0ce";
> +    sha256 = "sha256:1n4lgzsgg4502zh113d7pb1hw6bykqx6vpfp8j08z7y5clmdiwa6";

Typo indeed.
Ironically, they both build fine, which is probably part of the reason I forgot to change it :stuck_out_tongue: 
Thanks!
