From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pcsc-safenet: init at 10.0.37-0
Date: Wed, 20 Jan 2021 18:28:11 +0000
Message-ID: <110193.rc561182747@nixpkgs.nixlore.dev>
In-Reply-To: <110193.patch.27f2f35a06a8@nixpkgs.nixlore.dev>
References: <110193@nixpkgs.nixlore.dev> <110193.patch.27f2f35a06a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110193#discussion_r561182747
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/pcsc-safenet/default.nix b/pkgs/tools/security/pcsc-safenet/default.nix
> @@ -0,0 +1,98 @@
> [...]
> +  gtk2,
> +  fetchurl,
> +  lib,
> +  openssl,
> +  pcsclite,
> +  stdenv
> +}:
> +stdenv.mkDerivation rec {

```suggestion
{ stdenv
, lib
, fetchurl
, autoPatchelfHook
, dpkg
, gtk2
, openssl
, pcsclite
}:

stdenv.mkDerivation rec {
```
