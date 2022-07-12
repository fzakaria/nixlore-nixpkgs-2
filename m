From: "yurrriq" <yurrriq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] helmfile: 0.144.0 -> 0.145.2
Date: Tue, 12 Jul 2022 20:37:22 +0000
Message-ID: <181267.rc919406196@nixpkgs.nixlore.dev>
In-Reply-To: <181267.patch.af1462f0a227@nixpkgs.nixlore.dev>
References: <181267@nixpkgs.nixlore.dev> <181267.patch.af1462f0a227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181267#discussion_r919406196
X-GitHub-Login: yurrriq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/helmfile/default.nix b/pkgs/applications/networking/cluster/helmfile/default.nix
> @@ -1,27 +1,39 @@
> [...]
> -    description = "Deploy Kubernetes Helm charts";
> -    homepage = "https://github.com/roboll/helmfile";
> +    description = "Declarative spec for deploying Helm charts";
> +    longDescription = ''
> +      Declaratively deploy your Kubernetes manifests, Kustomize configs,
> +      and charts as Helm releases in one shot.
> +    '';
> +    inherit (src.meta) homepage;

perhaps https://helmfile.readthedocs.io here instead?
