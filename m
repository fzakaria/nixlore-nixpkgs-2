From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xcolor: unstable -> 0.5.0
Date: Fri, 20 Aug 2021 10:26:59 +0000
Message-ID: <134937.rc692841276@nixpkgs.nixlore.dev>
In-Reply-To: <134937.patch.803790c1a665@nixpkgs.nixlore.dev>
References: <134937@nixpkgs.nixlore.dev> <134937.patch.803790c1a665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134937#discussion_r692841276
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/xcolor/default.nix b/pkgs/tools/graphics/xcolor/default.nix
> @@ -1,30 +1,47 @@
> -{ lib, rustPlatform, fetchFromGitHub, fetchpatch, pkg-config, libX11, libXcursor, libxcb, python3 }:
> +{ lib, rustPlatform, fetchFromGitHub, fetchpatch, pkg-config, libX11, libXcursor

```suggestion
{ lib, rustPlatform, fetchFromGitHub, pkg-config, libX11, libXcursor
```
