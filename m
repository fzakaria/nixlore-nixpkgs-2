From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cert-manager-ctl: init 1.7.1
Date: Wed, 02 Feb 2022 02:07:54 +0000
Message-ID: <156599.rc797215953@nixpkgs.nixlore.dev>
In-Reply-To: <156599.r870016959@nixpkgs.nixlore.dev>
References: <156599@nixpkgs.nixlore.dev> <156599.r870016959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156599#discussion_r797215953
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/cert-manager-ctl/default.nix b/pkgs/applications/networking/cluster/cert-manager-ctl/default.nix
> @@ -0,0 +1,46 @@
> +{ lib, buildGoModule, fetchFromGitHub, installShellFiles }:
> +
> +buildGoModule rec {
> +  pname = "cert-manager-ctl";
> +  version = "1.6.1";

I think we can init it with the latest version (1.7.0) https://github.com/jetstack/cert-manager/releases/tag/v1.7.0
