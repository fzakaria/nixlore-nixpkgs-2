From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bottles: 2022.10.14.1 -> 2022.11.14
Date: Fri, 02 Dec 2022 20:29:56 +0000
Message-ID: <202265.rc1038508765@nixpkgs.nixlore.dev>
In-Reply-To: <202265.patch.0e598024620a@nixpkgs.nixlore.dev>
References: <202265@nixpkgs.nixlore.dev> <202265.patch.0e598024620a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202265#discussion_r1038508765
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -27657,10 +27659,12 @@ with pkgs;
>  
>    bonzomatic = callPackage ../applications/editors/bonzomatic { };
>  
> -  bottles = callPackage ../applications/misc/bottles {
> -    wine = null;
> +  bottles = callPackage ../applications/misc/bottles/fhsenv.nix {
> +    buildFHSUserEnv = buildFHSUserEnvBubblewrap;
>    };

```suggestion
  bottles = callPackage ../applications/misc/bottles/fhsenv.nix { };
```
