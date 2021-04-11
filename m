From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aws-c-common: 0.5.2 -> 0.5.4
Date: Sun, 11 Apr 2021 21:04:18 +0000
Message-ID: <119187.rc611245806@nixpkgs.nixlore.dev>
In-Reply-To: <119187.patch.0f2b10cbb63a@nixpkgs.nixlore.dev>
References: <119187@nixpkgs.nixlore.dev> <119187.patch.0f2b10cbb63a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119187#discussion_r611245806
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/aws-c-common/default.nix b/pkgs/development/libraries/aws-c-common/default.nix
> @@ -1,24 +1,19 @@
> -{ lib, stdenv, fetchFromGitHub, fetchpatch, cmake }:
> +{ lib, stdenv

```suggestion
{ lib
, stdenv
```
