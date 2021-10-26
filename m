From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] kumactl: init at 1.3.1
Date: Tue, 26 Oct 2021 21:48:22 +0000
Message-ID: <141858.rc736946984@nixpkgs.nixlore.dev>
In-Reply-To: <141858.patch.ff37a1bca3d0@nixpkgs.nixlore.dev>
References: <141858@nixpkgs.nixlore.dev> <141858.patch.ff37a1bca3d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141858#discussion_r736946984
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -26062,6 +26062,8 @@ with pkgs;
>    linkerd_edge = callPackage ../applications/networking/cluster/linkerd/edge.nix { };
>    linkerd_stable = linkerd;
>  
> +  kumactl = callPackage ../applications/networking/cluster/kumactl/default.nix { };

```suggestion
  kumactl = callPackage ../applications/networking/cluster/kumactl { };
```
