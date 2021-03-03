From: "johanot" <johanot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kubernetes: 1.19.5 -> 1.20.4 (dockerd -> containerd)
Date: Wed, 03 Mar 2021 09:09:02 +0000
Message-ID: <114737.rc586238719@nixpkgs.nixlore.dev>
In-Reply-To: <114737.rc586232169@nixpkgs.nixlore.dev>
References: <114737@nixpkgs.nixlore.dev> <114737.rc586232169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114737#discussion_r586238719
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/kubernetes/default.nix b/nixos/modules/services/cluster/kubernetes/default.nix
> @@ -279,6 +296,8 @@ in {
>        # dns addon is enabled by default
>        services.kubernetes.addons.dns.enable = mkDefault true;
>  
> +      environment.systemPackages = [pkgs.containerd];

Done (ff10d964fef1a459c2bdc3493c4dbc84151adfea)
