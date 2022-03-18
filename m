From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] argocd: 2.2.5 -> 2.3.1
Date: Fri, 18 Mar 2022 21:05:24 +0000
Message-ID: <163522.rc830350489@nixpkgs.nixlore.dev>
In-Reply-To: <163522.rc824751606@nixpkgs.nixlore.dev>
References: <163522@nixpkgs.nixlore.dev> <163522.rc824751606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163522#discussion_r830350489
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/argocd/default.nix b/pkgs/applications/networking/cluster/argocd/default.nix
> @@ -2,18 +2,18 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "sha256-/dfCUENrg4i4WL+hD5WK7OcDIILQSMLPsN717QvvZyY=";
>    };
>  
> -  vendorSha256 = "sha256-BVhts+gOM6nhcR1lkFzy7OJnainLXw5YdeseBBRF2xE=";
> +  vendorSha256 = "sha256-uA9sOMuVHKRRhSGoLyoKcUYU6NxtprVUITvVC+tot1g=";
> +
> +  subPackages = [ "cmd" ];

Even with cmd, there is a few packages there:

```
argocd
argocd-application-controller
argocd-dex
argocd-repo-server
argocd-server
argocd-util
```
