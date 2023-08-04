From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: update mainProgram docs
Date: Fri, 04 Aug 2023 17:31:43 +0000
Message-ID: <247130.rc1284685358@nixpkgs.nixlore.dev>
In-Reply-To: <247130.patch.61c0ecea5b98@nixpkgs.nixlore.dev>
References: <247130@nixpkgs.nixlore.dev> <247130.patch.61c0ecea5b98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247130#discussion_r1284685358
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/meta.nix b/lib/meta.nix
> @@ -132,10 +132,9 @@ rec {
> [...]
>        );
>  
> -  /* Get the path to the main program of a derivation with either
> -     meta.mainProgram or pname or name
> +  /* Get the path to the main program of a package based on meta.mainProgram
>  
> -     Type: getExe :: derivation -> string
> +     Type: getExe :: package -> string

@roberth changed the type too
