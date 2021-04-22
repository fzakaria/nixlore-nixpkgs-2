From: "lbpdt" <lbpdt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] argo: 3.0.0 -> 3.0.2
Date: Thu, 22 Apr 2021 09:41:20 +0000
Message-ID: <120183.rc618246676@nixpkgs.nixlore.dev>
In-Reply-To: <120183.patch.b3b984e7d46f@nixpkgs.nixlore.dev>
References: <120183@nixpkgs.nixlore.dev> <120183.patch.b3b984e7d46f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120183#discussion_r618246676
X-GitHub-Login: lbpdt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/argo/default.nix b/pkgs/applications/networking/cluster/argo/default.nix
> @@ -46,10 +46,11 @@ buildGoModule rec {
> [...]
>        -s -w
> -      -X github.com/argoproj/argo.version=${version}
> -      -X github.com/argoproj/argo.gitCommit=${src.rev}
> -      -X github.com/argoproj/argo.gitTreeState=clean
> -      -X github.com/argoproj/argo.gitTag=${version}
> +      -X github.com/argoproj/argo-workflows/v3.buildDate=unknown
> +      -X github.com/argoproj/argo-workflows/v3.gitCommit=${src.rev}
> +      -X github.com/argoproj/argo-workflows/v3.gitTag=${src.rev}

`v3.0.2` is actually the name of the git tag, not `3.0.2`.
