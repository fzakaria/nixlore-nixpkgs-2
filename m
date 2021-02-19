From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kubernetes-helm: support plugins
Date: Fri, 19 Feb 2021 09:51:05 +0000
Message-ID: <106901.rc579059423@nixpkgs.nixlore.dev>
In-Reply-To: <106901.patch.d87a39df1598@nixpkgs.nixlore.dev>
References: <106901@nixpkgs.nixlore.dev> <106901.patch.d87a39df1598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106901#discussion_r579059423
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/helm/plugins/default.nix b/pkgs/applications/networking/cluster/helm/plugins/default.nix
> @@ -0,0 +1,36 @@
> +{ stdenv, fetchFromGitHub, fetchurl, fetchzip }:
> +let
> +
> +  buildHelmPlugin = { name, ... }@attrs:

Can we expose this as well? So that people can build their own helm plugins in their own overlays?
