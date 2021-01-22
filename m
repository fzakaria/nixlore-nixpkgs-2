From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ammonite: Add installCheckPhase
Date: Fri, 22 Jan 2021 17:50:38 +0000
Message-ID: <110517.rc562801780@nixpkgs.nixlore.dev>
In-Reply-To: <110517.patch.01c7adc8731c@nixpkgs.nixlore.dev>
References: <110517@nixpkgs.nixlore.dev> <110517.patch.01c7adc8731c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110517#discussion_r562801780
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/ammonite/default.nix b/pkgs/development/tools/ammonite/default.nix
> @@ -1,5 +1,5 @@
> -{ stdenv, fetchurl, jre, nixosTests, writeScript, common-updater-scripts, git
> -, nixfmt, nix, coreutils, gnused, disableRemoteLogging ? true }:
> +{ stdenv, lib, fetchurl, jre, nixosTests, writeScript, common-updater-scripts, git
> +, nixfmt, nix, coreutils, gnused, util-linux, disableRemoteLogging ? true }:
>  
>  with stdenv.lib;

```suggestion
with lib;
```

Also I would prefer if lib is moved to the places it is needed.
