From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] macbook15-spi-driver: init at 0.1
Date: Tue, 16 Feb 2021 07:30:59 +0000
Message-ID: <113214.rc576600747@nixpkgs.nixlore.dev>
In-Reply-To: <113214.patch.116695a467ff@nixpkgs.nixlore.dev>
References: <113214@nixpkgs.nixlore.dev> <113214.patch.116695a467ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113214#discussion_r576600747
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/mbp-modules/macbook15-spi-driver/default.nix b/pkgs/os-specific/linux/mbp-modules/macbook15-spi-driver/default.nix
> @@ -0,0 +1,31 @@
> +{ lib, stdenv, kernel, fetchFromGitHub, }:
> +
> +stdenv.mkDerivation rec {
> +  name = "macbook15-spi-driver";

```suggestion
  pname = "macbook15-spi-driver";
```
