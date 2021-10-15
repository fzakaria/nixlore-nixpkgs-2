From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rstudio: 1.2.5042 -> 1.4.1717
Date: Fri, 15 Oct 2021 05:17:42 +0000
Message-ID: <139887.rc729528569@nixpkgs.nixlore.dev>
In-Reply-To: <139887.rc729521403@nixpkgs.nixlore.dev>
References: <139887@nixpkgs.nixlore.dev> <139887.rc729521403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139887#discussion_r729528569
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -27473,9 +27473,7 @@ with pkgs;
>    rsclock = callPackage ../applications/misc/rsclock { };
>  
>    rstudio = libsForQt5.callPackage ../applications/editors/rstudio {
> -    boost = boost166;
> -    llvmPackages = llvmPackages_7;
> -    jdk = jdk8; # TODO: remove override https://github.com/NixOS/nixpkgs/pull/89731
> +    jdk = jdk8;

they use jdk8 for their jenkins testing so i chose to leave it at 8
