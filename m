From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] env-lscolors: init at unstable-2021-07-27
Date: Wed, 11 May 2022 20:45:38 +0000
Message-ID: <148145.rc870740603@nixpkgs.nixlore.dev>
In-Reply-To: <148145.patch.aeb85cafef67@nixpkgs.nixlore.dev>
References: <148145@nixpkgs.nixlore.dev> <148145.patch.aeb85cafef67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148145#discussion_r870740603
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/env-lscolors/default.nix b/pkgs/tools/misc/env-lscolors/default.nix
> @@ -0,0 +1,37 @@
> +{ lib, stdenv, fetchFromGitHub }:
> +
> +stdenv.mkDerivation {
> +  pname = "env-lscolors-unstable";
> +  version = "2022-05-05"; # upstream don't do releases

```suggestion
  pname = "env-lscolors";
  version = "unstable-2022-05-05"; # upstream don't do releases
```
