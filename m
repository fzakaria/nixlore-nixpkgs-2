From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kube3d: increase discoverability
Date: Mon, 23 Nov 2020 16:18:06 +0000
Message-ID: <99563.rc528827417@nixpkgs.nixlore.dev>
In-Reply-To: <99563.rc528806592@nixpkgs.nixlore.dev>
References: <99563@nixpkgs.nixlore.dev> <99563.rc528806592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99563#discussion_r528827417
X-GitHub-Login: 06kellyjac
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

I added k3d to the short description because `nix search` uses `description` but doesn't look at `longDescription`

> `nix search` seems to only look at the short description so it's worth
including there too.

https://github.com/06kellyjac/nixpkgs/commit/83cd754e32c4651ce81887f7aca0336c53670407
