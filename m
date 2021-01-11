From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chisel: init at 1.7.3
Date: Mon, 11 Jan 2021 06:26:51 +0000
Message-ID: <108931.rc554787423@nixpkgs.nixlore.dev>
In-Reply-To: <108931.patch.383e70518af8@nixpkgs.nixlore.dev>
References: <108931@nixpkgs.nixlore.dev> <108931.patch.383e70518af8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108931#discussion_r554787423
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/chisel/default.nix b/pkgs/tools/networking/chisel/default.nix
> @@ -0,0 +1,34 @@
> +{ buildGoModule
> +, fetchFromGitHub
> +, stdenv
> +}:

```suggestion
{ stdenv, lib, fetchFromGitHub, buildGoModule }:
```
