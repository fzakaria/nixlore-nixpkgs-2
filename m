From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add LTS version of GnuPG and update libgcrypt to latest LTS version
Date: Thu, 13 Apr 2023 08:51:53 +0000
Message-ID: <215109.rc1165215046@nixpkgs.nixlore.dev>
In-Reply-To: <215109.patch.530ebd6c0ddc@nixpkgs.nixlore.dev>
References: <215109@nixpkgs.nixlore.dev> <215109.patch.530ebd6c0ddc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215109#discussion_r1165215046
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/gnupg/22.nix b/pkgs/tools/security/gnupg/22.nix
> @@ -0,0 +1,110 @@
> [...]
> +, gettext, libassuan, libgcrypt, libgpg-error, libiconv, libksba, npth
> +, adns, bzip2, gnutls, libusb1, openldap, readline, sqlite, zlib
> +, enableMinimal ? false
> +, withPcsc ? !enableMinimal, pcsclite
> +, guiSupport ? stdenv.isDarwin, pinentry
> +}:
> +
> +with lib;

with lib should not be over the entire file
