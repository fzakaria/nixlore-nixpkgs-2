From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] niv: fixes #106906
Date: Thu, 17 Dec 2020 20:44:05 +0000
Message-ID: <107096.rc545391612@nixpkgs.nixlore.dev>
In-Reply-To: <107096.rc545230930@nixpkgs.nixlore.dev>
References: <107096@nixpkgs.nixlore.dev> <107096.rc545230930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107096#discussion_r545391612
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -12515,7 +12515,7 @@ in
>  
>    hercules-ci-agent = callPackage ../development/tools/continuous-integration/hercules-ci-agent { };
>  
> -  niv = haskell.lib.justStaticExecutables haskellPackages.niv;
> +  niv = (haskell.lib.justStaticExecutables haskellPackages.niv).bin;

Good idea. Updated.
