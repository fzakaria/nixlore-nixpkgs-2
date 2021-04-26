From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] GlobalProtect-OpenConnect: init at 1.2.6
Date: Mon, 26 Apr 2021 09:50:59 +0000
Message-ID: <106465.rc620143352@nixpkgs.nixlore.dev>
In-Reply-To: <106465.patch.6160d7374f87@nixpkgs.nixlore.dev>
References: <106465@nixpkgs.nixlore.dev> <106465.patch.6160d7374f87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106465#discussion_r620143352
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/openconnect/default.nix b/pkgs/tools/networking/openconnect/default.nix
> @@ -22,13 +22,13 @@ in stdenv.mkDerivation rec {
> [...]
>    ];
>  
>    buildInputs = [ openssl gnutls gmp libxml2 stoken zlib ]
> -    ++ lib.optional stdenv.isDarwin darwin.apple_sdk.frameworks.PCSC;
> +    ++ lib.optional stdenv.isDarwin PCSC;
>    nativeBuildInputs = [ pkg-config ];
>  
>    meta = with lib; {

Please add https to the homepage and check if the license is lgpl21Plus or lgpl21Only?
