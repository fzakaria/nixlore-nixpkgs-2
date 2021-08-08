From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Bump version kubernetes split yaml 0.3.0
Date: Sun, 08 Aug 2021 12:56:00 +0000
Message-ID: <132893.rc684771072@nixpkgs.nixlore.dev>
In-Reply-To: <132893.patch.59a4378960ca@nixpkgs.nixlore.dev>
References: <132893@nixpkgs.nixlore.dev> <132893.patch.59a4378960ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132893#discussion_r684771072
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -25288,6 +25288,8 @@ in
>  
>    kubernetes-helm = callPackage ../applications/networking/cluster/helm { };
>  
> +  kubernetes-split-yaml = callPackage ../development/tools/kubernetes-split-yaml {  };

```suggestion
  kubernetes-split-yaml = callPackage ../development/tools/kubernetes-split-yaml { };
```
