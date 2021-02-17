From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xtrt: init at 61884fb
Date: Wed, 17 Feb 2021 02:57:43 +0000
Message-ID: <113352.rc577291320@nixpkgs.nixlore.dev>
In-Reply-To: <113352.patch.6c80f90e03d3@nixpkgs.nixlore.dev>
References: <113352@nixpkgs.nixlore.dev> <113352.patch.6c80f90e03d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113352#discussion_r577291320
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/archivers/xtrt/default.nix b/pkgs/tools/archivers/xtrt/default.nix
> @@ -0,0 +1,36 @@
> +{ bzip2, fetchFromGitHub, gzip, gnutar, lib, stdenv, unzip, xz }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "xtrt";
> +  version = "61884fb";

```suggestion
  version = "unstable-2021-02-17";
```
