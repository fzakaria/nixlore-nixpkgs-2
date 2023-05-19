From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcap-cli: init at v0.0.31
Date: Fri, 19 May 2023 17:00:08 +0000
Message-ID: <220057.rc1199181782@nixpkgs.nixlore.dev>
In-Reply-To: <220057.patch.e684920f0d59@nixpkgs.nixlore.dev>
References: <220057@nixpkgs.nixlore.dev> <220057.patch.e684920f0d59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220057#discussion_r1199181782
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/mcap/mcap-cli/default.nix b/pkgs/development/tools/mcap/mcap-cli/default.nix
> @@ -0,0 +1,32 @@
> +{ lib
> +, buildGoModule
> +, fetchFromGitHub
> +}:
> +
> +buildGoModule rec {
> +  pname = "mcap-cli";
> +  version = "0.0.28";

Looks like there are some newer releases available by now.
