From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] freeipa: init at 4.10.1
Date: Wed, 08 Mar 2023 12:56:46 +0000
Message-ID: <207115.rc1129389740@nixpkgs.nixlore.dev>
In-Reply-To: <207115@nixpkgs.nixlore.dev>
References: <207115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207115#discussion_r1129389740
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/sssd/default.nix b/pkgs/os-specific/linux/sssd/default.nix
> @@ -57,7 +57,7 @@ stdenv.mkDerivation rec {
>    nativeBuildInputs = [ autoreconfHook makeWrapper pkg-config doxygen ];
>    buildInputs = [ augeas dnsutils c-ares curl cyrus_sasl ding-libs libnl libunistring nss
>                    samba nfs-utils p11-kit python3 popt
> -                  talloc tdb tevent ldb pam openldap pcre2 libkrb5
> +                  talloc tdb tevent ldb pam openldap pcre2 libkrb5 libverto

or that
