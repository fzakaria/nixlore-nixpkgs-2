From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] popura: init at 0.4.6
Date: Sun, 27 Nov 2022 04:31:23 +0000
Message-ID: <203186.rc1032865192@nixpkgs.nixlore.dev>
In-Reply-To: <203186.patch.fa3bdfc956f7@nixpkgs.nixlore.dev>
References: <203186@nixpkgs.nixlore.dev> <203186.patch.fa3bdfc956f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203186#discussion_r1032865192
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/popura/default.nix b/pkgs/tools/networking/popura/default.nix
> @@ -0,0 +1,25 @@
> +{ buildGoModule
> +, fetchFromGitHub
> +, lib

> [Arguments should be listed in the order they are used, with the exception of lib, which always goes first.](https://nixos.org/manual/nixpkgs/unstable/#sec-syntax)
```suggestion
{ lib
, buildGoModule
, fetchFromGitHub
```
