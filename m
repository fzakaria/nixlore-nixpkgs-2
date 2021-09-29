From: "mikepurvis" <mikepurvis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rstudio: 1.2.5042 -> 1.4.1717
Date: Wed, 29 Sep 2021 14:08:02 +0000
Message-ID: <139887.rc718553628@nixpkgs.nixlore.dev>
In-Reply-To: <139887.patch.a2fa0691038f@nixpkgs.nixlore.dev>
References: <139887@nixpkgs.nixlore.dev> <139887.patch.a2fa0691038f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139887#discussion_r718553628
X-GitHub-Login: mikepurvis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -27172,9 +27172,9 @@ with pkgs;
>    rsclock = callPackage ../applications/misc/rsclock { };
>  
>    rstudio = libsForQt5.callPackage ../applications/editors/rstudio {
> -    boost = boost166;
> -    llvmPackages = llvmPackages_7;
> -    jdk = jdk8; # TODO: remove override https://github.com/NixOS/nixpkgs/pull/89731
> +    boost = boost169;

Is this override necessary now? 1.69 is the current default Boost in nixos-unstable.
