From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] argocd: 2.2.5 -> 2.3.1
Date: Fri, 11 Mar 2022 02:10:17 +0000
Message-ID: <163522.rc824330728@nixpkgs.nixlore.dev>
In-Reply-To: <163522.rc824168317@nixpkgs.nixlore.dev>
References: <163522@nixpkgs.nixlore.dev> <163522.rc824168317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163522#discussion_r824330728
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

Why? I mean is one more thing to keep control and ryantm's bot does not update by default, also I think these strategies of tracking is a bit irrelevant in Nix environment (but ok outside it).
