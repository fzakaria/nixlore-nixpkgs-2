From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] resilio-sync: fix build with libxcrypt and use autoPatchelfHook
Date: Thu, 20 Apr 2023 23:00:28 +0000
Message-ID: <224539.rc1173160821@nixpkgs.nixlore.dev>
In-Reply-To: <224539.patch.8c49f09be2e5@nixpkgs.nixlore.dev>
References: <224539@nixpkgs.nixlore.dev> <224539.patch.8c49f09be2e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224539#discussion_r1173160821
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/resilio-sync/default.nix b/pkgs/applications/networking/resilio-sync/default.nix
> @@ -1,4 +1,4 @@
> -{ lib, stdenv, fetchurl, libxcrypt, ... }:
> +{ lib, stdenv, fetchurl, autoPatchelfHook, libxcrypt-legacy, ... }:

```suggestion
{ lib, stdenv, fetchurl, autoPatchelfHook, libxcrypt-legacy }:
```
