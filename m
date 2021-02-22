From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Osmscout server
Date: Mon, 22 Feb 2021 01:10:42 +0000
Message-ID: <108354.rc579899682@nixpkgs.nixlore.dev>
In-Reply-To: <108354.patch.f30662cec953@nixpkgs.nixlore.dev>
References: <108354@nixpkgs.nixlore.dev> <108354.patch.f30662cec953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108354#discussion_r579899682
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libosmscout/default.nix b/pkgs/development/libraries/libosmscout/default.nix
> @@ -0,0 +1,24 @@
> +{ lib, mkDerivation, fetchgit, fetchpatch, cmake, pkgconfig

```suggestion
{ lib, mkDerivation, fetchgit, fetchpatch, cmake, pkg-config
```
