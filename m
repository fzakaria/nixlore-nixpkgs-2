From: "inkpot-monkey" <inkpot-monkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] Multiple perl packages
Date: Wed, 25 Aug 2021 14:39:46 +0000
Message-ID: <133753.rc695821364@nixpkgs.nixlore.dev>
In-Reply-To: <133753.rc695796789@nixpkgs.nixlore.dev>
References: <133753@nixpkgs.nixlore.dev> <133753.rc695796789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133753#discussion_r695821364
X-GitHub-Login: inkpot-monkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -11188,6 +11481,34 @@ let
> [...]
> +    propagatedBuildInputs = [ FileWhich Filechmod LEOCHARREDEBUG Linuxusermod YAML ];
> +    meta = {
> +      description = "Useful subs for coding cli scripts";
> +      license = with lib.licenses; [ artistic1 gpl1Plus ];
> +    };
> +  };
> +
> +  LEOCHARREDEBUG = LEOCHARREDebug;

Your right :) for some reason in my head the newer LEOCHARRE::Debug was backwards compatible with the older version but right now I cant find any reason to support my idea.

I'll remove this an for the pull request
