From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] argocd: 2.2.5 -> 2.3.1
Date: Fri, 18 Mar 2022 21:05:58 +0000
Message-ID: <163522.rc830350733@nixpkgs.nixlore.dev>
In-Reply-To: <163522.rc824757309@nixpkgs.nixlore.dev>
References: <163522@nixpkgs.nixlore.dev> <163522.rc824757309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163522#discussion_r830350733
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/argocd/default.nix b/pkgs/applications/networking/cluster/argocd/default.nix
> @@ -28,13 +28,15 @@ buildGoModule rec {
> [...]
>        "-X ${package_url}.gitTreeState=clean"
>      ];
>  
>    # Test is disabled because ksonnet is missing from nixpkgs.
>    # Log: https://gist.github.com/superherointj/79cbdc869dfd44d28a10dc6746ecb3f9
> +  # TODO Remove it in next release
> +  # https://github.com/argoproj/argo-cd/commit/df2d6497513630f873dc17452f5ad05aac4188d0
>    doCheck = false;

Not needed with cmd, also the drop of ksonnet did not have a release yet.
