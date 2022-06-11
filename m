From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hoard: init at 1.0.1
Date: Sat, 11 Jun 2022 12:49:37 +0000
Message-ID: <177275.rc895023111@nixpkgs.nixlore.dev>
In-Reply-To: <177275.patch.e329b995f260@nixpkgs.nixlore.dev>
References: <177275@nixpkgs.nixlore.dev> <177275.patch.e329b995f260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177275#discussion_r895023111
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/hoard/default.nix b/pkgs/tools/misc/hoard/default.nix
> @@ -0,0 +1,27 @@
> +{ lib, rustPlatform, fetchFromGitHub, ncurses, openssl, pkg-config, stdenv, Security, fetchpatch }:

```suggestion
{ lib, rustPlatform, fetchFromGitHub, ncurses, openssl, pkg-config, stdenv, Security }:
```
fetchpatch isn't needed
