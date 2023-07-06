From: "IogaMaster" <IogaMaster@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Initial buildZigPackage
Date: Thu, 06 Jul 2023 19:03:15 +0000
Message-ID: <241741.rc1254815637@nixpkgs.nixlore.dev>
In-Reply-To: <241741.rc1254815335@nixpkgs.nixlore.dev>
References: <241741@nixpkgs.nixlore.dev> <241741.rc1254815335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241741#discussion_r1254815637
X-GitHub-Login: IogaMaster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/zig/0.10.nix b/pkgs/development/compilers/zig/0.10.nix
> @@ -77,6 +77,10 @@ stdenv.mkDerivation rec {
>      $out/bin/zig test --cache-dir "$TMPDIR" -I $src/test $src/test/behavior.zig
>    '';
>  
> +  passthru.buildZigPackage = import ../../../build-support/zig/build-zig-package/default.nix {
> +    zig = finalAttrs.finalPackage;

Oh, thanks!
