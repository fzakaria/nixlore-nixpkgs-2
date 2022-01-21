From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vcluster: init at 0.5.3
Date: Fri, 21 Jan 2022 13:09:03 +0000
Message-ID: <156054.rc789644083@nixpkgs.nixlore.dev>
In-Reply-To: <156054.patch.4ddb05e51a84@nixpkgs.nixlore.dev>
References: <156054@nixpkgs.nixlore.dev> <156054.patch.4ddb05e51a84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156054#discussion_r789644083
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/vcluster/default.nix b/pkgs/applications/networking/cluster/vcluster/default.nix
> @@ -0,0 +1,47 @@
> +{ lib, buildGo117Module, fetchFromGitHub, installShellFiles }:
> +
> +buildGo117Module rec {
> +  pname = "vcluster";
> +  version = "0.5.3";
> +  commit = "e86061ec411aecb034fb2350b92ed6d283d00e86";

Not used
