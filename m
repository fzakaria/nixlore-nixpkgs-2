From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pouf: init at 0.4.1
Date: Mon, 25 Apr 2022 23:54:01 +0000
Message-ID: <170330.rc858110044@nixpkgs.nixlore.dev>
In-Reply-To: <170330.patch.68bc787f2df4@nixpkgs.nixlore.dev>
References: <170330@nixpkgs.nixlore.dev> <170330.patch.68bc787f2df4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170330#discussion_r858110044
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/pouf/default.nix b/pkgs/tools/misc/pouf/default.nix
> @@ -0,0 +1,27 @@
> +{ lib,
> +  stdenv,
> +  fetchFromGitHub,
> +  rustPlatform

```suggestion
{ lib
, stdenv
, fetchFromGitHub
, rustPlatform
```
