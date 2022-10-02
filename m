From: "newAM" <newAM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tealdeer: 1.5.0 -> 1.6.0
Date: Sun, 02 Oct 2022 01:37:06 +0000
Message-ID: <194008.rc985165006@nixpkgs.nixlore.dev>
In-Reply-To: <194008.rc985163770@nixpkgs.nixlore.dev>
References: <194008@nixpkgs.nixlore.dev> <194008.rc985163770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194008#discussion_r985165006
X-GitHub-Login: newAM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/tealdeer/default.nix b/pkgs/tools/misc/tealdeer/default.nix
> @@ -2,40 +2,45 @@
> [...]
> +      --zsh completion/zsh_tealdeer
>    '';
>  
> -  # disable tests for now since one needs network
> -  # what is unavailable in sandbox build
> -  # and i can't disable just this one
> -  doCheck = false;
> +  # requires internet access

Done!
