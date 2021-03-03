From: "johanot" <johanot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kubernetes: 1.19.5 -> 1.20.4 (dockerd -> containerd)
Date: Wed, 03 Mar 2021 09:09:21 +0000
Message-ID: <114737.rc586238927@nixpkgs.nixlore.dev>
In-Reply-To: <114737.rc586232074@nixpkgs.nixlore.dev>
References: <114737@nixpkgs.nixlore.dev> <114737.rc586232074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114737#discussion_r586238927
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/kubernetes/default.nix b/nixos/modules/services/cluster/kubernetes/default.nix
> @@ -117,6 +134,12 @@ in {
>        default = null;
>      };
>  
> +    containerdConfigFile = mkOption {

Yeah, removed that, sorry. That was a leftover from the past. :) (ff10d964fef1a459c2bdc3493c4dbc84151adfea)
