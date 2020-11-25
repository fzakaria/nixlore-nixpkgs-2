From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] keyutils: fix build with llvm/clang
Date: Wed, 25 Nov 2020 20:08:30 +0000
Message-ID: <104930.rc530617873@nixpkgs.nixlore.dev>
In-Reply-To: <104930.patch.71abbfb0e867@nixpkgs.nixlore.dev>
References: <104930@nixpkgs.nixlore.dev> <104930.patch.71abbfb0e867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104930#discussion_r530617873
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/keyutils/default.nix b/pkgs/os-specific/linux/keyutils/default.nix
> @@ -1,4 +1,4 @@
> -{ stdenv, fetchurl }:
> +{ stdenv, lib, fetchurl }:

```suggestion
{ stdenv, fetchurl }:
```
