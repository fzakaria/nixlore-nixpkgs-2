From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chart-testing: add runtimeInputs
Date: Tue, 01 Nov 2022 11:38:03 +0000
Message-ID: <198048.rc1010337307@nixpkgs.nixlore.dev>
In-Reply-To: <198048.patch.3db5d748a7d2@nixpkgs.nixlore.dev>
References: <198048@nixpkgs.nixlore.dev> <198048.patch.3db5d748a7d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198048#discussion_r1010337307
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/helm/chart-testing/default.nix b/pkgs/applications/networking/cluster/helm/chart-testing/default.nix
> @@ -1,4 +1,16 @@
> -{ lib, buildGoModule, fetchFromGitHub, installShellFiles }:
> +{
> +  buildGoModule,

Please revert this or use nixpkgs-fmt
