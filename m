From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chart-testing: init at 3.4.0
Date: Sat, 07 Aug 2021 10:10:43 +0000
Message-ID: <132904.rc684614247@nixpkgs.nixlore.dev>
In-Reply-To: <132904.patch.dae92ad5e6b7@nixpkgs.nixlore.dev>
References: <132904@nixpkgs.nixlore.dev> <132904.patch.dae92ad5e6b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132904#discussion_r684614247
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -25503,6 +25503,8 @@ in
>  
>    kubernetes-helmPlugins = dontRecurseIntoAttrs (callPackage ../applications/networking/cluster/helm/plugins { });
>  
> +  chart-testing = callPackage ../applications/networking/cluster/helm/chart-testing.nix { };

```suggestion
  chart-testing = callPackage ../applications/networking/cluster/helm/chart-testing { };
```
