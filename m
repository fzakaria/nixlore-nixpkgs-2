From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] help2man: restore nls support on darwin, make nls explicit
Date: Tue, 18 Jan 2022 09:02:28 +0000
Message-ID: <150637.rc786538414@nixpkgs.nixlore.dev>
In-Reply-To: <150637.patch.e68d2cf12840@nixpkgs.nixlore.dev>
References: <150637@nixpkgs.nixlore.dev> <150637.patch.e68d2cf12840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150637#discussion_r786538414
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/help2man/default.nix b/pkgs/development/tools/misc/help2man/default.nix
> @@ -1,4 +1,4 @@
> -{ lib, stdenv, fetchurl, perlPackages, gettext }:
> +{ lib, stdenv, fetchurl, perlPackages, gettext, libintl }:

```suggestion
{ lib, stdenv, fetchurl, perlPackages, gettext }:
```
