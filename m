From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinygo: 0.26.0 -> 0.30.0
Date: Wed, 04 Oct 2023 07:20:27 +0000
Message-ID: <251527.rc1345313483@nixpkgs.nixlore.dev>
In-Reply-To: <251527.rc1344723335@nixpkgs.nixlore.dev>
References: <251527@nixpkgs.nixlore.dev> <251527.rc1344723335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251527#discussion_r1345313483
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/tinygo/default.nix b/pkgs/development/compilers/tinygo/default.nix
> @@ -121,27 +122,30 @@ buildGoModule rec {
> [...]
> +        done
>        done
> -    done
> -  '';
> +    '';
>  
>    checkPhase = lib.optionalString (tinygoTests != [ ] && tinygoTests != null) ''
>      make ''${tinygoTests[@]} XTENSA=0 ${lib.optionalString stdenv.isDarwin "AVR=0"}

done
