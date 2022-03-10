From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] argocd: 2.2.5 -> 2.3.1
Date: Thu, 10 Mar 2022 21:40:32 +0000
Message-ID: <163522.rc824183129@nixpkgs.nixlore.dev>
In-Reply-To: <163522.rc824168317@nixpkgs.nixlore.dev>
References: <163522@nixpkgs.nixlore.dev> <163522.rc824168317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163522#discussion_r824183129
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/argocd/default.nix b/pkgs/applications/networking/cluster/argocd/default.nix
> @@ -28,13 +28,15 @@ buildGoModule rec {
>        "-s" "-w"
>        "-X ${package_url}.version=${version}"
>        "-X ${package_url}.buildDate=unknown"
> -      "-X ${package_url}.gitCommit=${commit}"
> -      "-X ${package_url}.gitTag=${tag}"
> +      "-X ${package_url}.gitCommit=unknown"

https://github.com/argoproj/argo-cd/blob/b37eee1054e42c873699460dd5e2447c2f9fe5a6/common/version.go#L10
