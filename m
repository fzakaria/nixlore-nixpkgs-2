From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgs/stdenv/linux: Add powerpc64 bootstrap-files
Date: Mon, 02 Oct 2023 10:08:08 +0000
Message-ID: <255451.rc1342504855@nixpkgs.nixlore.dev>
In-Reply-To: <255451.rc1342385227@nixpkgs.nixlore.dev>
References: <255451@nixpkgs.nixlore.dev> <255451.rc1342385227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255451#discussion_r1342504855
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/linux/make-bootstrap-tools-cross.nix b/pkgs/stdenv/linux/make-bootstrap-tools-cross.nix
> @@ -22,6 +22,7 @@ in lib.mapAttrs (n: make) (with lib.systems.examples; {
>    mipsel-linux-gnu         = mipsel-linux-gnu;
>    mips64el-linux-gnuabin32 = mips64el-linux-gnuabin32;
>    mips64el-linux-gnuabi64  = mips64el-linux-gnuabi64;
> +  powerpc64 = ppc64;

I could change it to `powerpc64-linux-gnuabielfv2`, but I think I'll wait for the exact formatting of these to be decided over in that PR.
