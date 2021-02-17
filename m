From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shhgit: init at 0.4-7e55062
Date: Wed, 17 Feb 2021 03:16:48 +0000
Message-ID: <113284.rc577296740@nixpkgs.nixlore.dev>
In-Reply-To: <113284.rc577034321@nixpkgs.nixlore.dev>
References: <113284@nixpkgs.nixlore.dev> <113284.rc577034321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113284#discussion_r577296740
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/shhgit/default.nix b/pkgs/tools/security/shhgit/default.nix
> @@ -0,0 +1,26 @@
> +{ lib
> +, buildGoModule
> +, fetchFromGitHub
> +}:
> +
> +buildGoModule rec {
> +  pname = "shhgit";

The situation around this is totally unclear right now so I am just ignoring this.
