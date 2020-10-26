From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] kube3d: 3.0.2 -> 3.1.0 -> 3.1.1 -> 3.1.2 -> 3.1.3 -> 3.1.4 -> 3.1.5
Date: Mon, 26 Oct 2020 09:13:05 +0000
Message-ID: <99725.rc511811984@nixpkgs.nixlore.dev>
In-Reply-To: <99725.rc511639959@nixpkgs.nixlore.dev>
References: <99725@nixpkgs.nixlore.dev> <99725.rc511639959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99725#discussion_r511811984
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/kube3d/default.nix b/pkgs/applications/networking/cluster/kube3d/default.nix
> @@ -2,16 +2,16 @@
>  
>  buildGoModule rec {
>    pname = "kube3d";
> -  version = "3.0.2";
> -  k3sVersion = "1.18.6-k3s1";
> +  version = "3.1.5";
> +  k3sVersion = "1.18.9-k3s1";

I've just been copying whatever value is in the released k3d binary, the image can be overriden with the `--image` flag when creating the cluster
