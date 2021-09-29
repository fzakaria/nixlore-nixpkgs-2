From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rstudio: 1.2.5042 -> 1.4.1717
Date: Wed, 29 Sep 2021 13:53:28 +0000
Message-ID: <139887.rc718538811@nixpkgs.nixlore.dev>
In-Reply-To: <139887.patch.a2fa0691038f@nixpkgs.nixlore.dev>
References: <139887@nixpkgs.nixlore.dev> <139887.patch.a2fa0691038f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139887#discussion_r718538811
X-GitHub-Login: SuperSandro2000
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
> +    #llvmPackages = llvmPackages_7;

```suggestion
```
