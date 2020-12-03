From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ibus-mozc: 2.23.2815.102 -> 2.23.4206.102
Date: Thu, 03 Dec 2020 09:04:11 +0000
Message-ID: <105767.rc534972423@nixpkgs.nixlore.dev>
In-Reply-To: <105767.patch.d95f55e5e3fe@nixpkgs.nixlore.dev>
References: <105767@nixpkgs.nixlore.dev> <105767.patch.d95f55e5e3fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105767#discussion_r534972423
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/ibus-engines/ibus-mozc/default.nix b/pkgs/tools/inputmethods/ibus-engines/ibus-mozc/default.nix
> @@ -1,5 +1,6 @@
> -{ clangStdenv, fetchFromGitHub, fetchpatch, which, ninja, python, gyp, pkgconfig
> -, protobuf, ibus, gtk2, zinnia, qt5, libxcb, tegaki-zinnia-japanese }:
> +{ clangStdenv, fetchFromGitHub, which, ninja, python, gyp, pkgconfig
> +, protobuf, ibus, gtk2, zinnia, qt5, libxcb, tegaki-zinnia-japanese, python37Packages

```suggestion
, protobuf, ibus, gtk2, zinnia, qt5, libxcb, tegaki-zinnia-japanese, python3Packages
```
Please don't hardcode minor python versions.
