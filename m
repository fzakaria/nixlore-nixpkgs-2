From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] argocd-autopilot: init at 0.2.30
Date: Wed, 09 Mar 2022 23:24:36 +0000
Message-ID: <147388.rc823180203@nixpkgs.nixlore.dev>
In-Reply-To: <147388.rc762174741@nixpkgs.nixlore.dev>
References: <147388@nixpkgs.nixlore.dev> <147388.rc762174741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147388#discussion_r823180203
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/argocd-autopilot/default.nix b/pkgs/applications/networking/cluster/argocd-autopilot/default.nix
> @@ -0,0 +1,53 @@
> +{ lib, buildGoModule, fetchFromGitHub }:
> +
> +buildGoModule rec {
> +  pname = "argocd-autopilot";
> +  version = "0.2.25";
> +  commit = "b769e2e9886c1355aedffee42077245d120ff4f1";

+1 for removing it and leaving just version, I was using this the same way and was way too boring to update the PR from bot, I am dropping it for the next release.
