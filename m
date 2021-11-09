From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Misc cleanups and minor formatting
Date: Tue, 09 Nov 2021 12:50:18 +0000
Message-ID: <145101.rc745585078@nixpkgs.nixlore.dev>
In-Reply-To: <145101.patch.43163844c093@nixpkgs.nixlore.dev>
References: <145101@nixpkgs.nixlore.dev> <145101.patch.43163844c093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145101#discussion_r745585078
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/loxodo/default.nix b/pkgs/applications/misc/loxodo/default.nix
> @@ -1,19 +1,17 @@
> -{ lib, python27Packages, fetchgit }:
> -let
> -  py = python27Packages;
> -  python = py.python;
> -in
> -py.buildPythonApplication {
> +{ lib, python2, fetchgit }:

```suggestion
{ lib, python2, fetchFromGitHub }:
```
