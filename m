From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-doc: 0.5.1 -> 0.5.2
Date: Sat, 25 Dec 2021 07:08:13 +0000
Message-ID: <152038.rc775115236@nixpkgs.nixlore.dev>
In-Reply-To: <152038.patch.56322b217e9f@nixpkgs.nixlore.dev>
References: <152038@nixpkgs.nixlore.dev> <152038.patch.56322b217e9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152038#discussion_r775115236
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -32890,7 +32890,7 @@ with pkgs;
>  
>    nix-eval-jobs = callPackage ../tools/package-management/nix-eval-jobs { };
>  
> -  nix-doc = callPackage ../tools/package-management/nix-doc { nix = nix_2_3; };
> +  nix-doc = callPackage ../tools/package-management/nix-doc { inherit nix; };

```suggestion
  nix-doc = callPackage ../tools/package-management/nix-doc { };
```
