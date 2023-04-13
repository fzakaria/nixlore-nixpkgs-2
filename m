From: "sinuscosinustan" <sinuscosinustan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] containerlab: init at version 0.32.1
Date: Thu, 13 Apr 2023 18:07:59 +0000
Message-ID: <196282.rc1165871065@nixpkgs.nixlore.dev>
In-Reply-To: <196282.patch.f2056c3861b7@nixpkgs.nixlore.dev>
References: <196282@nixpkgs.nixlore.dev> <196282.patch.f2056c3861b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196282#discussion_r1165871065
X-GitHub-Login: sinuscosinustan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/containerlab/default.nix b/pkgs/tools/virtualization/containerlab/default.nix
> @@ -0,0 +1,29 @@
> +{ lib, fetchFromGitHub, buildGoModule }:
> +
> +buildGoModule rec {
> +  pname = "containerlab";
> +  version = "0.32.1";

I know the PR is a bit old, but could you please update it to 0.39.0?
