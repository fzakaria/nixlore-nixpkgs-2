From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] android-tools: init at 31.0.0p1
Date: Mon, 31 May 2021 07:19:19 +0000
Message-ID: <124992.rc642267071@nixpkgs.nixlore.dev>
In-Reply-To: <124992.rc642148843@nixpkgs.nixlore.dev>
References: <124992@nixpkgs.nixlore.dev> <124992.rc642148843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124992#discussion_r642267071
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/android-tools/default.nix b/pkgs/tools/misc/android-tools/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +, protobuf, zlib, gtest, brotli, lz4, zstd, libusb1, pcre2
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "android-tools";
> +  version = "31.0.0p1";
> +
> +  src = fetchurl {

How many sources would we need to declare in Nix to achieve the same? I'd prefer if all sources were declared transparently instead of relying on an opaque tarball.
