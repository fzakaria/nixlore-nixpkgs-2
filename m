From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tmuxifier: init at 0.13.0
Date: Sun, 10 Sep 2023 02:28:40 +0000
Message-ID: <254328.rc1320678453@nixpkgs.nixlore.dev>
In-Reply-To: <254328@nixpkgs.nixlore.dev>
References: <254328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254328#discussion_r1320678453
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/tmuxifier/default.nix b/pkgs/tools/misc/tmuxifier/default.nix
> @@ -0,0 +1,41 @@
> +{ lib, stdenv, fetchFromGitHub, installShellFiles, gnused }:

`sed` is [included](https://nixos.org/manual/nixpkgs/stable/#sec-tools-of-stdenv) in the `stdenv`.
```suggestion
{ lib, stdenv, fetchFromGitHub, installShellFiles }:
```
