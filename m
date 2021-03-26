From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.fourcolor: init at 1.2.3
Date: Fri, 26 Mar 2021 09:15:40 +0000
Message-ID: <116078.rc602124484@nixpkgs.nixlore.dev>
In-Reply-To: <116078.patch.35cfd7761c72@nixpkgs.nixlore.dev>
References: <116078@nixpkgs.nixlore.dev> <116078.patch.35cfd7761c72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116078#discussion_r602124484
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/coq-packages.nix b/pkgs/top-level/coq-packages.nix
> @@ -33,6 +33,7 @@ let
>        equations = callPackage ../development/coq-modules/equations { };
>        fiat_HEAD = callPackage ../development/coq-modules/fiat/HEAD.nix {};
>        flocq = callPackage ../development/coq-modules/flocq {};
> +      fourcolor = callPackage ../development/coq-modules/fourcolor {};

```suggestion
      fourcolor = callPackage ../development/coq-modules/fourcolor { };
```
