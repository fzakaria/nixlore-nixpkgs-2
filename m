From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gnupg23: add variant for beta 2.3.3
Date: Fri, 21 May 2021 12:27:10 +0000
Message-ID: <121083.rc636877829@nixpkgs.nixlore.dev>
In-Reply-To: <121083.patch.4392b8163fae@nixpkgs.nixlore.dev>
References: <121083@nixpkgs.nixlore.dev> <121083.patch.4392b8163fae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121083#discussion_r636877829
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/gnupg/23.nix b/pkgs/tools/security/gnupg/23.nix
> @@ -0,0 +1,102 @@
> [...]
> +    sha256 = "sha256-xJjbNGqbmks5nlFMj1bfwKiIzo8yfxA3b/mERSzRVOw=";
> +  };
> +
> +  depsBuildBuild = [ buildPackages.stdenv.cc ];
> +  nativeBuildInputs = [ pkg-config texinfo ];
> +  buildInputs = [
> +    libgcrypt libassuan libksba libiconv npth gettext
> +    readline libusb1 gnutls adns openldap zlib bzip2 sqlite

For tpm2 support
```suggestion
    readline libusb1 gnutls adns openldap zlib bzip2 sqlite tpm2-tss
```
