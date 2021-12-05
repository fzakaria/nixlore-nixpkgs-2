From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Tuxedo Control Center
Date: Sun, 05 Dec 2021 05:39:26 +0000
Message-ID: <135841.rc762513625@nixpkgs.nixlore.dev>
In-Reply-To: <135841@nixpkgs.nixlore.dev>
References: <135841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135841#discussion_r762513625
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/tuxedo-control-center/README.md b/pkgs/os-specific/linux/tuxedo-control-center/README.md
> @@ -0,0 +1,6 @@
> +# How to update
> +
> +1. Bump the version of `tuxedo-control-center` in [packages.json](./packages.json) to the latest on [tuxedocomputers/tuxedo-control-center](https://github.com/tuxedocomputers/tuxedo-control-center)
> +2. Run `generate-dependencies.sh`
> +3. Set the version in [default.nix](./default.nix). (Version can be found in [tuxedocomputers/tuxedo-control-center/package.json](https://github.com/tuxedocomputers/tuxedo-control-center/blob/master/package.json))
> +4. Build and test

Maybe move this inline next to version so that reviewer also see it.
