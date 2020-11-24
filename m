From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kube3d: increase discoverability
Date: Tue, 24 Nov 2020 23:56:29 +0000
Message-ID: <99563.rc530020112@nixpkgs.nixlore.dev>
In-Reply-To: <99563.rc528806592@nixpkgs.nixlore.dev>
References: <99563@nixpkgs.nixlore.dev> <99563.rc528806592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99563#discussion_r530020112
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/kube3d/default.nix b/pkgs/applications/networking/cluster/kube3d/default.nix
> @@ -1,42 +1,51 @@
> [...]
> -
> -  doCheck = false;
> -
> -  meta = with stdenv.lib; {
> +  meta = with lib; {
>      homepage = "https://github.com/rancher/k3d";
> -    description = "A helper to run k3s (Lightweight Kubernetes. 5 less than k8s) in a docker container";
> +    description = "A helper to run k3s (Lightweight Kubernetes. 5 less than k8s) in a docker container - k3d";

I think this is fine with me. Sound good to leave it @SuperSandro2000?
