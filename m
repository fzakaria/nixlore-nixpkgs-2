From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ttaenc: init at 3.4.1
Date: Sun, 31 Dec 2023 13:18:27 +0000
Message-ID: <238757.rc1438882834@nixpkgs.nixlore.dev>
In-Reply-To: <238757.r1799655466@nixpkgs.nixlore.dev>
References: <238757@nixpkgs.nixlore.dev> <238757.r1799655466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238757#discussion_r1438882834
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/ttaenc/default.nix b/pkgs/applications/audio/ttaenc/default.nix
> @@ -0,0 +1,32 @@
> +{ stdenv, lib, fetchurl }: stdenv.mkDerivation (finalAttrs: {

```suggestion
{ lib
, stdenv
, fetchurl
}:

stdenv.mkDerivation (finalAttrs: {
```

small formatting thing but it makes this a lot nicer to read
