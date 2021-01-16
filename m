From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dovecot: add lua support
Date: Sat, 16 Jan 2021 17:06:41 +0000
Message-ID: <109551.rc558965266@nixpkgs.nixlore.dev>
In-Reply-To: <109551.patch.210cea33c8f7@nixpkgs.nixlore.dev>
References: <109551@nixpkgs.nixlore.dev> <109551.patch.210cea33c8f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109551#discussion_r558965266
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mail/dovecot/default.nix b/pkgs/servers/mail/dovecot/default.nix
> @@ -52,14 +60,13 @@ stdenv.mkDerivation rec {
> [...]
> -    "--with-lz4"
> +    "--with-icu"
>      "--with-ldap"
>      "--with-lucene"
> -    "--with-icu"
> +    "--with-lz4"
> +    "--with-ssl=openssl"
> +    "--with-zlib"

I reordered these, because they were quite random and ldap was enabled twice.
