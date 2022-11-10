From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cotp: init at 1.1.0
Date: Thu, 10 Nov 2022 23:36:24 +0000
Message-ID: <200434.rc1019704501@nixpkgs.nixlore.dev>
In-Reply-To: <200434.patch.54c8b865d7d9@nixpkgs.nixlore.dev>
References: <200434@nixpkgs.nixlore.dev> <200434.patch.54c8b865d7d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200434#discussion_r1019704501
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/cotp/default.nix b/pkgs/applications/misc/cotp/default.nix
> @@ -0,0 +1,33 @@
> +{
> +  lib,
> +  stdenv,
> +  rustPlatform,
> +  fetchFromGitHub,
> +  AppKit,
> +  libxcb,
> +}:

```suggestion
{ lib
, stdenv
, rustPlatform
, fetchFromGitHub
, AppKit
, libxcb,
}:
```
