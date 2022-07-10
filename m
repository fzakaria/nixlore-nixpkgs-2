From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pass-secret-service: unstable-2020-04-12 -> unstable-2022-03-21
Date: Sun, 10 Jul 2022 19:41:55 +0000
Message-ID: <168879.rc917438354@nixpkgs.nixlore.dev>
In-Reply-To: <168879.rc917392678@nixpkgs.nixlore.dev>
References: <168879@nixpkgs.nixlore.dev> <168879.rc917392678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168879#discussion_r917438354
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/pass-secret-service/default.nix b/pkgs/applications/misc/pass-secret-service/default.nix
> @@ -1,26 +1,49 @@
> [...]
> -    rev = "f6fbca6ac3ccd16bfec407d845ed9257adf74dfa";
> -    sha256 = "0rm4pbx1fiwds1v7f99khhh7x3inv9yniclwd95mrbgljk3cc6a4";
> +    rev = "149f8557e07098eee2f46561eea61e83255ac59b";
> +    sha256 = "sha256-+/pFi6+K8rl0Ihm6cp/emUQVtau6+Apl8/VEr9AI0Xs=";
>    };
>  
> +  patches = [
> +    # Only needed until PR #30 on upstream is merged.

Fixed.
