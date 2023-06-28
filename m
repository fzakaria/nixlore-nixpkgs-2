From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nodejs: fix cross-compilation from aarch64-linux to x86_64-linux
Date: Wed, 28 Jun 2023 12:40:16 +0000
Message-ID: <238377.rc1245148404@nixpkgs.nixlore.dev>
In-Reply-To: <238377.patch.2c88411556d0@nixpkgs.nixlore.dev>
References: <238377@nixpkgs.nixlore.dev> <238377.patch.2c88411556d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238377#discussion_r1245148404
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/nodejs/v20.nix b/pkgs/development/web/nodejs/v20.nix
> @@ -16,5 +16,6 @@ buildNodejs {
>      ./disable-darwin-v8-system-instrumentation-node19.patch
>      ./bypass-darwin-xcrun-node16.patch
>      ./node-npm-build-npm-package-logic.patch
> +    ./common-gypi-cross.patch

This patch is not nixpkgs-specific, right? Do you think you could make an upstream PR for this patch and `fetchpatch` it here?

I'm sure we wouldn't be the only ones to benefit from nodejs having working aarch64-linux -> x86_64-linux cross :)

Thank you for this work!
