From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] catppuccin-catwalk: init at 0.4.0
Date: Fri, 28 Jul 2023 09:07:34 +0000
Message-ID: <245476.rc1277304922@nixpkgs.nixlore.dev>
In-Reply-To: <245476.rc1277302073@nixpkgs.nixlore.dev>
References: <245476@nixpkgs.nixlore.dev> <245476.rc1277302073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245476#discussion_r1277304922
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/catppuccin-catwalk/default.nix b/pkgs/development/tools/misc/catppuccin-catwalk/default.nix
> @@ -0,0 +1,36 @@
> +{ lib
> +, fetchPypi
> +, python3
> +,
> +}:
> +
> +python3.pkgs.buildPythonApplication rec {
> +  pname = "catppuccin-catwalk";

`catwalk` is one of the `toolbox` packages.
https://github.com/catppuccin/toolbox#-catwalk
