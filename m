From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freeplane: init at 1.8.11
Date: Mon, 22 Feb 2021 01:34:36 +0000
Message-ID: <113935.rc579903857@nixpkgs.nixlore.dev>
In-Reply-To: <113935.patch.1ee4be2377f5@nixpkgs.nixlore.dev>
References: <113935@nixpkgs.nixlore.dev> <113935.patch.1ee4be2377f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113935#discussion_r579903857
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/freeplane/default.nix b/pkgs/applications/misc/freeplane/default.nix
> @@ -0,0 +1,37 @@
> +{ stdenv, lib, fetchurl, unzip, makeWrapper, jre }:
> +
> +stdenv.mkDerivation rec {
> +  version = "1.8.11";
> +  pname = "freeplane";

```suggestion
  pname = "freeplane";
  version = "1.8.11";
```
