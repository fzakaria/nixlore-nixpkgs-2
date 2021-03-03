From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kubernetes: 1.19.5 -> 1.20.4 (dockerd -> containerd)
Date: Wed, 03 Mar 2021 08:59:38 +0000
Message-ID: <114737.rc586232074@nixpkgs.nixlore.dev>
In-Reply-To: <114737.patch.7b5c38e97384@nixpkgs.nixlore.dev>
References: <114737@nixpkgs.nixlore.dev> <114737.patch.7b5c38e97384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114737#discussion_r586232074
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/kubernetes/default.nix b/nixos/modules/services/cluster/kubernetes/default.nix
> @@ -117,6 +134,12 @@ in {
>        default = null;
>      };
>  
> +    containerdConfigFile = mkOption {

Not sure I understand what `containerdConfigFile` is used for, also `default = defaultContainerdConfigFile;` seems redundant with the `containerd` `configFile = mkDefault defaultContainerdConfigFile;`?
