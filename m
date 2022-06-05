From: "psibi" <psibi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tgswitch: use buildGoModule
Date: Sun, 05 Jun 2022 03:34:24 +0000
Message-ID: <176244.rc889643611@nixpkgs.nixlore.dev>
In-Reply-To: <176244.rc889566038@nixpkgs.nixlore.dev>
References: <176244@nixpkgs.nixlore.dev> <176244.rc889566038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176244#discussion_r889643611
X-GitHub-Login: psibi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/tgswitch/default.nix b/pkgs/applications/networking/cluster/tgswitch/default.nix
> @@ -1,5 +1,5 @@
> -{ buildGoPackage, lib, fetchFromGitHub }:
> -buildGoPackage rec {
> +{ buildGoModule, lib, fetchFromGitHub }:
> +buildGoModule rec {

Thanks!
