From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/sourcehut: init
Date: Tue, 16 Feb 2021 01:02:29 +0000
Message-ID: <113244.rc576490077@nixpkgs.nixlore.dev>
In-Reply-To: <113244.r590822717@nixpkgs.nixlore.dev>
References: <113244@nixpkgs.nixlore.dev> <113244.r590822717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113244#discussion_r576490077
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/sourcehut/fetchNodeModules.nix b/pkgs/applications/version-management/sourcehut/fetchNodeModules.nix
> @@ -1,4 +1,4 @@
> -{ lib, stdenv, jq }: { src, nodejs, sha256 }:
> +{ stdenv, lib, jq }: { src, nodejs, sha256 }:

```suggestion
{ lib, stdenv, jq }: { src, nodejs, sha256 }:
```
