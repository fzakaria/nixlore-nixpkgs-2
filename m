From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] argocd: 2.2.5 -> 2.3.1
Date: Thu, 10 Mar 2022 22:12:52 +0000
Message-ID: <163522.rc824218469@nixpkgs.nixlore.dev>
In-Reply-To: <163522.rc824168317@nixpkgs.nixlore.dev>
References: <163522@nixpkgs.nixlore.dev> <163522.rc824168317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163522#discussion_r824218469
X-GitHub-Login: thiagokokada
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

Then I think it is better that you keep the commit to be specified like before (and add maybe a comment remembering people that they need to update the commit if they update the version).
