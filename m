From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: fix versions starting with 'v'
Date: Mon, 28 Feb 2022 13:37:50 +0000
Message-ID: <162205.rc815895025@nixpkgs.nixlore.dev>
In-Reply-To: <162205.rc815837524@nixpkgs.nixlore.dev>
References: <162205@nixpkgs.nixlore.dev> <162205.rc815837524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162205#discussion_r815895025
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/packet/default.nix b/pkgs/development/tools/packet/default.nix
> @@ -3,12 +3,12 @@
> [...]
>  buildGoPackage rec {
>    pname = "packet";
> -  version = "v2.2.2";
> +  version = "2.2.2";
>  
>    goPackagePath = "github.com/ebsarr/packet";
>  
>    src = fetchgit {

go2nix is only used for first generation and is kinda outdated/deprecated. This change is fine and also changing to fetchFromGitHub. Also the comment can be removed.
