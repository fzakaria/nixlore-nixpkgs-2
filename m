From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] remarkable2-toolchain: init at 2.5.2
Date: Sun, 08 Nov 2020 12:00:00 +0000
Message-ID: <103030.rc519372198@nixpkgs.nixlore.dev>
In-Reply-To: <103030.patch.cf20c83c4197@nixpkgs.nixlore.dev>
References: <103030@nixpkgs.nixlore.dev> <103030.patch.cf20c83c4197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103030#discussion_r519372198
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/remarkable/remarkable2-toolchain/default.nix b/pkgs/development/tools/misc/remarkable/remarkable2-toolchain/default.nix
> @@ -0,0 +1,39 @@
> +{ stdenv, fetchurl, libarchive, python3, file }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "remarkable-toolchain";

```suggestion
  pname = "remarkable2-toolchain";
```
