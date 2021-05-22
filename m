From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gfshare: init at 2.0.0
Date: Sat, 22 May 2021 15:04:29 +0000
Message-ID: <123762.rc637414383@nixpkgs.nixlore.dev>
In-Reply-To: <123762.patch.bf0a5ffbf483@nixpkgs.nixlore.dev>
References: <123762@nixpkgs.nixlore.dev> <123762.patch.bf0a5ffbf483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123762#discussion_r637414383
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/gfshare/default.nix b/pkgs/tools/security/gfshare/default.nix
> @@ -0,0 +1,26 @@
> +{ lib, stdenv, fetchgit, autoreconfHook }: stdenv.mkDerivation rec {
> +  pname = "gfshare";

```suggestion
{ lib, stdenv, fetchgit, autoreconfHook }:

stdenv.mkDerivation rec {
  pname = "gfshare";
```
