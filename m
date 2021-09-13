From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/security/wrappers: make well-typed
Date: Mon, 13 Sep 2021 08:38:18 +0000
Message-ID: <126289.rc707122284@nixpkgs.nixlore.dev>
In-Reply-To: <126289.rc649161068@nixpkgs.nixlore.dev>
References: <126289@nixpkgs.nixlore.dev> <126289.rc649161068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126289#discussion_r707122284
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/wrappers/default.nix b/nixos/modules/security/wrappers/default.nix
> @@ -210,5 +247,33 @@ in
>              ln --symbolic $wrapperDir ${wrapperDir}
>            fi
>          '';
> +
> +    ###### wrappers consistency checks
> +    system.extraDependencies = lib.singleton (pkgs.runCommandNoCCLocal

Fixed.
