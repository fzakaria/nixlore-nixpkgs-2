From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cen64: init at unstable-2020-02-20
Date: Sat, 20 Feb 2021 04:58:29 +0000
Message-ID: <113750.rc579596336@nixpkgs.nixlore.dev>
In-Reply-To: <113750.patch.ed08ba414e2a@nixpkgs.nixlore.dev>
References: <113750@nixpkgs.nixlore.dev> <113750.patch.ed08ba414e2a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113750#discussion_r579596336
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/cen64/default.nix b/pkgs/misc/emulators/cen64/default.nix
> @@ -0,0 +1,29 @@
> +{ lib, cmake, fetchFromGitHub, libGL, libiconv, libX11, openal, stdenv }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "cen64";
> +  version = "20200220-git";

```suggestion
  version = "unstable-2020-02-20";
```
