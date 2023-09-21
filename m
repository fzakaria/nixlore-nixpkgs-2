From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bob: add completion
Date: Thu, 21 Sep 2023 21:11:52 +0000
Message-ID: <256341.rc1333608622@nixpkgs.nixlore.dev>
In-Reply-To: <256341.patch.cd2cd54da8da@nixpkgs.nixlore.dev>
References: <256341@nixpkgs.nixlore.dev> <256341.patch.cd2cd54da8da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256341#discussion_r1333608622
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/bob/default.nix b/pkgs/development/tools/build-managers/bob/default.nix
> @@ -1,4 +1,4 @@
> -{ lib, buildGoModule, fetchFromGitHub }:
> +{ lib, buildGoModule, fetchFromGitHub, installShellFiles }:

```suggestion
{ lib, stdenv, buildGoModule, fetchFromGitHub, installShellFiles }:
```
