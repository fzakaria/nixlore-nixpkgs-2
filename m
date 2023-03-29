From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] k3s_1_23: remove; k3s_1_24: remove; k3s_1_25: remove
Date: Wed, 29 Mar 2023 19:29:47 +0000
Message-ID: <222604.rc1152393746@nixpkgs.nixlore.dev>
In-Reply-To: <222604.rc1152317640@nixpkgs.nixlore.dev>
References: <222604@nixpkgs.nixlore.dev> <222604.rc1152317640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222604#discussion_r1152393746
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -31049,10 +31049,10 @@ with pkgs;
> [...]
>  
> -  k3s_1_23 = callPackage ../applications/networking/cluster/k3s/1_23 { };
> -  k3s_1_24 = callPackage ../applications/networking/cluster/k3s/1_24 { };
> -  k3s_1_25 = callPackage ../applications/networking/cluster/k3s/1_25 { };
> -  k3s_1_26 = callPackage ../applications/networking/cluster/k3s/1_26 { };
> +  # Kubernetes version support matrix: https://endoflife.date/kubernetes
> +  k3s_1_24 = callPackage ../applications/networking/cluster/k3s/1_24 { }; # Remove after 2023-07-28
> +  k3s_1_25 = callPackage ../applications/networking/cluster/k3s/1_25 { }; # Remove after 2023-10-27

> so what's the big deal?

Communication.

> Are you saying that everyone is running out of date releases of k3s?

I don't know.

As requested at Matrix. Will remove versions k3s_1_24 and k3s_1_25 too.
