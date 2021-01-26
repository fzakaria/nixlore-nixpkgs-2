From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] treewide: Fix or comment where fetchFromGitHub fetches a commit which is not on a branch on the specified repo
Date: Tue, 26 Jan 2021 15:21:33 +0000
Message-ID: <110857.rc564594977@nixpkgs.nixlore.dev>
In-Reply-To: <110857.patch.10c78e998f75@nixpkgs.nixlore.dev>
References: <110857@nixpkgs.nixlore.dev> <110857.patch.10c78e998f75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110857#discussion_r564594977
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/trellis/default.nix b/pkgs/development/tools/trellis/default.nix
> @@ -13,15 +13,15 @@ stdenv.mkDerivation rec {
>  
>    srcs = [
>      (fetchFromGitHub {
> -       owner  = "SymbiFlow";
> +       owner  = "YosysHQ";

Checked: this is the upstream.
