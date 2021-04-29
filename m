From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] argocd: 1.8.6 -> 2.0.1
Date: Thu, 29 Apr 2021 10:57:21 +0000
Message-ID: <120049.rc622941338@nixpkgs.nixlore.dev>
In-Reply-To: <120049.rc622700181@nixpkgs.nixlore.dev>
References: <120049@nixpkgs.nixlore.dev> <120049.rc622700181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120049#discussion_r622941338
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/argocd/default.nix b/pkgs/applications/networking/cluster/argocd/default.nix
> @@ -1,40 +1,74 @@
> [...]
> +
> +  # Test is disabled because ksonnet is missing from nixpkgs.
> +  # Log: https://gist.github.com/superherointj/79cbdc869dfd44d28a10dc6746ecb3f9
>    doCheck = false;
> +  checkInputs = [
> +    helm
> +    kustomize
> +    #ksonnet

Today's tests require ksonnet, is relevant to be explicit about what is missing.
