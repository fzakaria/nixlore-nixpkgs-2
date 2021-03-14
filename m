From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] grakn: init at version 1.8.4
Date: Sun, 14 Mar 2021 18:14:09 +0000
Message-ID: <116334.rc593939710@nixpkgs.nixlore.dev>
In-Reply-To: <116334.patch.c85c1494e645@nixpkgs.nixlore.dev>
References: <116334@nixpkgs.nixlore.dev> <116334.patch.c85c1494e645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116334#discussion_r593939710
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -168,6 +168,8 @@ in
>    buildFHSUserEnvChroot = callPackage ../build-support/build-fhs-userenv { };
>    buildFHSUserEnvBubblewrap = callPackage ../build-support/build-fhs-userenv-bubblewrap { };
>  
> +  grakn = callPackage ../servers/grakn/grakn.nix {};

```suggestion
  grakn = callPackage ../servers/grakn/grakn.nix { };
```

Please sort the package in the right section alphabetically.
