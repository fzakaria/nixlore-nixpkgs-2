From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ocl-icd: update platforms, remove outdated postPatch
Date: Sat, 11 Sep 2021 11:29:09 +0000
Message-ID: <137342.rc706601505@nixpkgs.nixlore.dev>
In-Reply-To: <137342.patch.9a8a35786a13@nixpkgs.nixlore.dev>
References: <137342@nixpkgs.nixlore.dev> <137342.patch.9a8a35786a13@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137342#discussion_r706601505
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ocl-icd/default.nix b/pkgs/development/libraries/ocl-icd/default.nix
> @@ -1,26 +1,24 @@
> -{lib, stdenv, fetchurl, ruby, opencl-headers, addOpenGLRunpath }:
> +{ pkgs, lib, stdenv, fetchFromGitHub, ruby, opencl-headers, addOpenGLRunpath }:

```suggestion
{ lib, stdenv, fetchFromGitHub, ruby, autoreconfHook, opencl-headers, addOpenGLRunpath }:
```
