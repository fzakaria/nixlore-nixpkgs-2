From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages_5_13.perf: fix build
Date: Tue, 29 Jun 2021 22:30:26 +0000
Message-ID: <128537.rc661006252@nixpkgs.nixlore.dev>
In-Reply-To: <128537.patch.a128e443c4cf@nixpkgs.nixlore.dev>
References: <128537@nixpkgs.nixlore.dev> <128537.patch.a128e443c4cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128537#discussion_r661006252
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/perf.nix b/pkgs/os-specific/linux/kernel/perf.nix
> @@ -1,7 +1,11 @@
>  { lib, stdenv, kernel, elfutils, python2, python3, perl, newt, slang, asciidoc, xmlto, makeWrapper
>  , docbook_xsl, docbook_xml_dtd_45, libxslt, flex, bison, pkg-config, libunwind, binutils
>  , libiberty, audit, libbfd, libopcodes, openssl, systemtap, numactl
> -, zlib, withGtk ? false, gtk2 ? null
> +, zlib
> +, withGtk ? false
> +, gtk2 ? null

```suggestion
, gtk2
```
