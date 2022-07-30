From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: Two small cleanups
Date: Sat, 30 Jul 2022 15:26:34 +0000
Message-ID: <183967.rc933833746@nixpkgs.nixlore.dev>
In-Reply-To: <183967.rc933808809@nixpkgs.nixlore.dev>
References: <183967@nixpkgs.nixlore.dev> <183967.rc933808809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183967#discussion_r933833746
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/default.nix b/pkgs/stdenv/default.nix
> @@ -38,28 +38,10 @@ let
> [...]
> -    armv7m-linux = stagesLinux;
> -    armv8a-linux = stagesLinux;
> -    armv8r-linux = stagesLinux;
> -    armv8m-linux = stagesLinux;
> -    aarch64-linux = stagesLinux;
> -    mipsel-linux = stagesLinux;
> -    mips64el-linux = stagesLinux;
> -    powerpc-linux = /* stagesLinux */ stagesNative;

I mentioned it in the commit message. I don't think special case ought to exist, and I don't think anyone is using `powerpc-linux` as opposed to the newer Power arches anyways
