From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] catppuccin-catwalk: init at 0.4.0
Date: Thu, 27 Jul 2023 03:07:18 +0000
Message-ID: <245476.rc1275682799@nixpkgs.nixlore.dev>
In-Reply-To: <245476@nixpkgs.nixlore.dev>
References: <245476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245476#discussion_r1275682799
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/catppuccin-catwalk/default.nix b/pkgs/development/python-modules/catppuccin-catwalk/default.nix
> @@ -0,0 +1,35 @@
> +{ lib
> +, buildPythonApplication
> +, fetchPypi
> +, pillow
> +, poetry-core
> +,
> +}: buildPythonApplication rec {

```suggestion
{ lib
, fetchPypi
, python3
}:

python3.pkgs.buildPythonApplication rec {
```
