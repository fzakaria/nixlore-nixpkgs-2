From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fermyon-spin: init at 1.2.1
Date: Thu, 18 May 2023 16:14:15 +0000
Message-ID: <230900.rc1198015688@nixpkgs.nixlore.dev>
In-Reply-To: <230900.patch.4e55ebd4e564@nixpkgs.nixlore.dev>
References: <230900@nixpkgs.nixlore.dev> <230900.patch.4e55ebd4e564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230900#discussion_r1198015688
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -7528,6 +7528,8 @@ with pkgs;
>  
>    feedgnuplot = callPackage ../tools/graphics/feedgnuplot { };
>  
> +  fermyon_spin = callPackage ../development/tools/fermyon_spin { };

```suggestion
  fermyon-spin = callPackage ../development/tools/fermyon-spin { };
```
