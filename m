From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Infnoise: init at master
Date: Thu, 15 Apr 2021 16:08:57 +0000
Message-ID: <119081.rc614204009@nixpkgs.nixlore.dev>
In-Reply-To: <119081.patch.dca0aec9b820@nixpkgs.nixlore.dev>
References: <119081@nixpkgs.nixlore.dev> <119081.patch.dca0aec9b820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119081#discussion_r614204009
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/drivers/infnoise/default.nix b/pkgs/misc/drivers/infnoise/default.nix
> @@ -0,0 +1,43 @@
> +{ lib, stdenv, fetchFromGitHub, libftdi }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "infnoise";
> +  version = "2019-08-12";

```suggestion
  version = "unstable-2019-08-12";
```
