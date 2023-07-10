From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add pkgsCross.emscripten, replacing hand-crafted emscriptenPackages
Date: Mon, 10 Jul 2023 20:52:25 +0000
Message-ID: <217428.rc1258903271@nixpkgs.nixlore.dev>
In-Reply-To: <217428.patch.de01f1579dee@nixpkgs.nixlore.dev>
References: <217428@nixpkgs.nixlore.dev> <217428.patch.de01f1579dee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217428#discussion_r1258903271
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2311.section.md b/nixos/doc/manual/release-notes/rl-2311.section.md
> @@ -125,3 +125,5 @@ The module update takes care of the new config syntax and the data itself (user
>    ./common/auto-format-root-device.nix ];` When you use the systemd initrd, you
>    can automatically format the root device by setting
>    `virtualisation.fileSystems."/".autoFormat = true;`.
> +
> +- `emscriptenPackages` and `buildEmscriptenPackage` have been replaced with `pkgsCross.emscripten` and `pkgsCross.emscripten.stdenv.mkDerivation`.

don't add directly at the end but at a random location to prevent merge conflicts
