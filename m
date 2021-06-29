From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kustomize_3: init at 3.10.0
Date: Tue, 29 Jun 2021 23:46:33 +0000
Message-ID: <128593.rc661034942@nixpkgs.nixlore.dev>
In-Reply-To: <128593.patch.d0f4bb9cf8ae@nixpkgs.nixlore.dev>
References: <128593@nixpkgs.nixlore.dev> <128593.patch.d0f4bb9cf8ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128593#discussion_r661034942
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -13718,6 +13718,8 @@ in
>  
>    kustomize = callPackage ../development/tools/kustomize { };
>  
> +  kustomize_3 = callPackage ../development/tools/kustomize/3.10.0.nix { };

```suggestion
  kustomize_3 = callPackage ../development/tools/kustomize/3.nix { };
```
