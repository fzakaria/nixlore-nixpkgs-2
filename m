From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boops: init at 1.4.0
Date: Sat, 22 May 2021 14:51:06 +0000
Message-ID: <123940.rc637412923@nixpkgs.nixlore.dev>
In-Reply-To: <123940.patch.6ceed3e9c674@nixpkgs.nixlore.dev>
References: <123940@nixpkgs.nixlore.dev> <123940.patch.6ceed3e9c674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123940#discussion_r637412923
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/boops/default.nix b/pkgs/applications/audio/boops/default.nix
> @@ -0,0 +1,28 @@
> +{ stdenv, lib, fetchFromGitHub, xorg, cairo, lv2, libsndfile, pkg-config }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "BOops";

```suggestion
  pname = "boops";
```
