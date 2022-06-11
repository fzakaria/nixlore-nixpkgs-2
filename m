From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] werf: 1.2.107 -> 1.2.114
Date: Sat, 11 Jun 2022 14:36:22 +0000
Message-ID: <176452.rc895032815@nixpkgs.nixlore.dev>
In-Reply-To: <176452.patch.2a8762a9e5f4@nixpkgs.nixlore.dev>
References: <176452@nixpkgs.nixlore.dev> <176452.patch.2a8762a9e5f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176452#discussion_r895032815
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/werf/default.nix b/pkgs/applications/networking/cluster/werf/default.nix
> @@ -52,9 +59,15 @@ buildGoModule rec {
> [...]
> -    homepage = "https://github.com/werf/werf";
>      description = "GitOps delivery tool";
> +    longDescription = ''
> +      The CLI tool gluing Git, Docker, Helm & Kubernetes with any CI system to
> +      implement CI/CD and Giterminism.
> +    '';
> +    homepage = "https://github.com/werf/werf";
> +    changelog = "${meta.homepage}/releases/tag/${src.rev}";

Please don't substitute homepage here so that people can easily clock on the link and it does not get broken by accident.
