From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.bottombar: init at 1.0
Date: Thu, 29 Jun 2023 11:15:15 +0000
Message-ID: <240337.rc1246481947@nixpkgs.nixlore.dev>
In-Reply-To: <240337.patch.8a05296acc89@nixpkgs.nixlore.dev>
References: <240337@nixpkgs.nixlore.dev> <240337.patch.8a05296acc89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240337#discussion_r1246481947
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nutils/default.nix b/pkgs/development/python-modules/nutils/default.nix
> @@ -44,6 +51,7 @@ buildPythonPackage rec {
>  
>    meta = with lib; {
>      description = "Numerical Utilities for Finite Element Analysis";
> +    changelog = "https://github.com/evalf/bottombar/releases/tag/v${version}";
>      homepage = "https://www.nutils.org/";
>      license = licenses.mit;
>      broken = stdenv.hostPlatform.isAarch64;

```suggestion
```

Builds fine on aarch64-linux/darwin.
