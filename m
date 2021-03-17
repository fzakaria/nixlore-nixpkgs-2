From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] treewide: don't reference aliases in packages
Date: Wed, 17 Mar 2021 08:18:46 +0000
Message-ID: <116564.rc595796884@nixpkgs.nixlore.dev>
In-Reply-To: <116564.patch.819ab46fe783@nixpkgs.nixlore.dev>
References: <116564@nixpkgs.nixlore.dev> <116564.patch.819ab46fe783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116564#discussion_r595796884
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/nixops/shell.nix b/pkgs/applications/networking/cluster/nixops/shell.nix
> @@ -3,7 +3,7 @@
>  pkgs.mkShell {
>    buildInputs = [
>      pkgs.poetry2nix.cli
> -    pkgs.pkgconfig
> +    pkgs.pkg-config

Does this need to be changed in the nixops repo?
