From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kubemq: init kubemq-community at 2.2.12 and kubemqctl at 3.5.1
Date: Fri, 11 Mar 2022 10:03:11 +0000
Message-ID: <163657.rc824564511@nixpkgs.nixlore.dev>
In-Reply-To: <163657.patch.e65da5e795e6@nixpkgs.nixlore.dev>
References: <163657@nixpkgs.nixlore.dev> <163657.patch.e65da5e795e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163657#discussion_r824564511
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -26985,6 +26987,8 @@ with pkgs;
>    kubernetes = callPackage ../applications/networking/cluster/kubernetes { };
>    kubectl = callPackage ../applications/networking/cluster/kubernetes/kubectl.nix { };
>  
> +  kubemqctl = callPackage ../applications/networking/cluster/kubemqctl/default.nix { };

```suggestion
  kubemqctl = callPackage ../applications/networking/cluster/kubemqctl { };
```
