From: "michaelCTS" <michaelCTS@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Init unixODBCDrivers.msodbcsql17 darwin
Date: Mon, 24 Jul 2023 14:08:26 +0000
Message-ID: <244648.rc1272318196@nixpkgs.nixlore.dev>
In-Reply-To: <244648.rc1271354114@nixpkgs.nixlore.dev>
References: <244648@nixpkgs.nixlore.dev> <244648.rc1271354114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244648#discussion_r1272318196
X-GitHub-Login: michaelCTS
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/patch-dylib.sh b/pkgs/build-support/setup-hooks/patch-dylib.sh
> @@ -0,0 +1,55 @@
> +# The equivalent of patchelf but for .dylib / mach-o / shared libraries on macOS
> +#
> +# Patches the paths to shared library dependencies to use libs in the nix store.

Not sure where that is, but lib paths starting with `/nix/store` and `/System` are filtered out on https://github.com/NixOS/nixpkgs/pull/244648/files#diff-6b3b9a2e1c1c242c4d64291c7ac2ef7b1ff33b2981a5d4f1fb692c3f8caacc92R26
