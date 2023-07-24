From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Init unixODBCDrivers.msodbcsql17 darwin
Date: Mon, 24 Jul 2023 09:33:42 +0000
Message-ID: <244648.rc1271998003@nixpkgs.nixlore.dev>
In-Reply-To: <244648.patch.96636058993a@nixpkgs.nixlore.dev>
References: <244648@nixpkgs.nixlore.dev> <244648.patch.96636058993a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244648#discussion_r1271998003
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/patch-dylib.sh b/pkgs/build-support/setup-hooks/patch-dylib.sh
> @@ -0,0 +1,55 @@
> +# The equivalent of patchelf but for .dylib / mach-o / shared libraries on macOS
> +#
> +# Patches the paths to shared library dependencies to use libs in the nix store.
> +# The script is not magical and expects the caller to provide a list of paths
> +# where library dependencies can be found.
> +#
> +# For example if a.dylib depended on /usr/lib/b.dylib, there's a chance the latter
> +# does not actually exist and can be found somewhere in /nix/store/XXX-libb/lib/b.dylib.

```suggestion
# does not actually exist and can be found somewhere in /nix/store/XXX-lib/lib/b.dylib.
```
