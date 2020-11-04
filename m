From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Initial implementation of cross-compilation to Knuth's MMIX
Date: Wed, 04 Nov 2020 17:02:22 +0000
Message-ID: <102766.rc517495113@nixpkgs.nixlore.dev>
In-Reply-To: <102766.rc517493879@nixpkgs.nixlore.dev>
References: <102766@nixpkgs.nixlore.dev> <102766.rc517493879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102766#discussion_r517495113
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
> @@ -109,6 +109,10 @@ rec {
>      platform = platforms.riscv-multiplatform "32";
>    };
>  
> +  mmix = {
> +    config = "mmix";

I think I tried this and GCC couldn't build. I'll try and see.
