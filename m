From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kubespy: init at 0.5.1
Date: Mon, 06 Jul 2020 03:23:58 +0000
Message-ID: <92197.rc449965503@nixpkgs.nixlore.dev>
In-Reply-To: <92197.patch.89b8786c3578@nixpkgs.nixlore.dev>
References: <92197@nixpkgs.nixlore.dev> <92197.patch.89b8786c3578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92197#discussion_r449965503
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/kubespy/default.nix b/pkgs/applications/networking/cluster/kubespy/default.nix
> @@ -0,0 +1,33 @@
> +{ lib, buildGoModule, fetchFromGitHub, installShellFiles }:
> +
> +buildGoModule rec {
> +  pname = "kubespy";
> +  version = "0.5.1";
> +
> +  goPackagePath = "github.com/pulumi/kubespy";

i believe this is unused with buildGoModule
```suggestion
```
