From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] GlobalProtect-OpenConnect: init at 1.2.6
Date: Tue, 19 Jan 2021 01:48:31 +0000
Message-ID: <106465.rc559866023@nixpkgs.nixlore.dev>
In-Reply-To: <106465.rc559491802@nixpkgs.nixlore.dev>
References: <106465@nixpkgs.nixlore.dev> <106465.rc559491802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106465#discussion_r559866023
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/openconnect/default.nix b/pkgs/tools/networking/openconnect/default.nix
> @@ -20,15 +47,15 @@ in stdenv.mkDerivation rec {
> [...]
> +    "--with-vpnc-script=${vpnc}/bin/vpnc-script"
>      "--disable-nls"
>      "--without-openssl-version-check"
>    ];
>  
>    buildInputs = [ openssl gnutls gmp libxml2 stoken zlib ]
> -    ++ stdenv.lib.optional stdenv.isDarwin darwin.apple_sdk.frameworks.PCSC;
> +    ++ stdenv.lib.optional stdenv.isDarwin PCSC;

conflicts resolved.
