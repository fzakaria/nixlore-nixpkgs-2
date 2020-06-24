From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [haskell-updates] haskellPackages.stan: Fix build
Date: Wed, 24 Jun 2020 02:30:23 +0000
Message-ID: <91383.rc444610135@nixpkgs.nixlore.dev>
In-Reply-To: <91383.patch.0bdd6f22b490@nixpkgs.nixlore.dev>
References: <91383@nixpkgs.nixlore.dev> <91383.patch.0bdd6f22b490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91383#discussion_r444610135
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1576,4 +1576,12 @@ self: super: {
>      extraPrefix = "";
>    }));
>  
> +  # 2020-06-24: Jailbreaking because of restrictive test dep bounds
> +  # https://github.com/NixOS/nixpkgs/pull/91319#issuecomment-647844448

Did you mean for this to be a link to the upstream trial library?
