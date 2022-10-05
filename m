From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] bcc: 0.24.0 -> 0.25.0; bpftrace: 0.15.0 -> 0.16.0
Date: Wed, 05 Oct 2022 09:49:25 +0000
Message-ID: <189078.rc987738297@nixpkgs.nixlore.dev>
In-Reply-To: <189078.patch.c09962fb2c52@nixpkgs.nixlore.dev>
References: <189078@nixpkgs.nixlore.dev> <189078.patch.c09962fb2c52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189078#discussion_r987738297
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/bpftrace/default.nix b/pkgs/os-specific/linux/bpftrace/default.nix
> @@ -1,4 +1,4 @@
> -{ lib, stdenv, fetchFromGitHub, fetchpatch
> +{ lib, stdenv, fetchFromGitHub,

```suggestion
{ lib, stdenv, fetchFromGitHub
```
