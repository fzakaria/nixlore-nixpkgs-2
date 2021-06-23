From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] taskspooler: init at 1.0
Date: Wed, 23 Jun 2021 11:40:14 +0000
Message-ID: <127881.rc657011734@nixpkgs.nixlore.dev>
In-Reply-To: <127881.patch.ca8b252d19cc@nixpkgs.nixlore.dev>
References: <127881@nixpkgs.nixlore.dev> <127881.patch.ca8b252d19cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127881#discussion_r657011734
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/taskspooler/default.nix b/pkgs/tools/system/taskspooler/default.nix
> @@ -0,0 +1,30 @@
> +{ stdenv, lib, fetchurl, makeWrapper, coreutils }:
> +stdenv.mkDerivation rec {

```suggestion
{ stdenv, lib, fetchurl, makeWrapper, coreutils }:

stdenv.mkDerivation rec {
```
