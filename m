From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] powerdns, pdns-recursor: find config in /etc by default
Date: Sun, 26 Feb 2023 01:22:43 +0000
Message-ID: <218280.rc1118002797@nixpkgs.nixlore.dev>
In-Reply-To: <218280.patch.dd481f2ee3bc@nixpkgs.nixlore.dev>
References: <218280@nixpkgs.nixlore.dev> <218280.patch.dd481f2ee3bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218280#discussion_r1118002797
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/dns/pdns/default.nix b/pkgs/servers/dns/pdns/default.nix
> @@ -36,6 +36,7 @@ stdenv.mkDerivation rec {
>      "--with-libsodium"
>      "--with-sqlite3"
>      "--with-libcrypto=${openssl.dev}"
> +    "sysconfdir=/etc/powerdns"

Same here.
