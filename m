From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] k3s_1_23: remove; k3s_1_24: remove; k3s_1_25: remove
Date: Wed, 29 Mar 2023 18:55:43 +0000
Message-ID: <222604.rc1152362062@nixpkgs.nixlore.dev>
In-Reply-To: <222604.rc1152317640@nixpkgs.nixlore.dev>
References: <222604@nixpkgs.nixlore.dev> <222604.rc1152317640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222604#discussion_r1152362062
X-GitHub-Login: mweinelt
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

NixOS's users need to migrate to the latest version provided during a release to ensure the security of their deployment anyway, so what's the big deal?

Are you saying that everyone is running out of date releases of k3s?
