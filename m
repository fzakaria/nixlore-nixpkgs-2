From: "hzeller" <hzeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Add systemverilog plugin to yosys
Date: Mon, 26 Sep 2022 22:58:10 +0000
Message-ID: <173225.rc980579873@nixpkgs.nixlore.dev>
In-Reply-To: <173225.patch.c526f70d1b2e@nixpkgs.nixlore.dev>
References: <173225@nixpkgs.nixlore.dev> <173225.patch.c526f70d1b2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173225#discussion_r980579873
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/yosys/plugins/symbiflow.nix b/pkgs/development/compilers/yosys/plugins/symbiflow.nix
> @@ -8,25 +8,24 @@
> [...]
> +    owner  = "chipsalliance";
> +    repo   = "yosys-f4pga-plugins";
> +    rev    = "aadd1735b2b7af0472e56dc23f1035d6e1904712";
> +    hash   = "sha256-gmpEx+8XDN7f+6e/YG25VKgdadwqApPqU3S6OB4AryA=";
>    };
>  
> -  version = "2022.01.06";
> +  version = "2022.05.13";

Maybe it is worthwhile updating this to latest head as well (I guess this PR has sitting for a while)
