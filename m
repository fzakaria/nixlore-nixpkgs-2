From: "sagikazarmark" <sagikazarmark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] argocd-autopilot: init at 0.2.30
Date: Wed, 08 Dec 2021 02:44:36 +0000
Message-ID: <147388.rc764508947@nixpkgs.nixlore.dev>
In-Reply-To: <147388.rc762174741@nixpkgs.nixlore.dev>
References: <147388@nixpkgs.nixlore.dev> <147388.rc762174741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147388#discussion_r764508947
X-GitHub-Login: sagikazarmark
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

@jonringer what do you think would be the better option.
