From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/portunus: use openldap compiled with libxcrypt-legacy
Date: Sun, 14 May 2023 23:24:29 +0000
Message-ID: <231502.rc1193225478@nixpkgs.nixlore.dev>
In-Reply-To: <231502@nixpkgs.nixlore.dev>
References: <231502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231502#discussion_r1193225478
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -23144,6 +23144,7 @@ with pkgs;
>    openldap = callPackage ../development/libraries/openldap {
>      openssl = openssl_legacy;
>    };
> +  openldap-libxcrypt-legacy = openldap.override { libxcrypt = libxcrypt-legacy; };

Maybe it's worth overriding the description so things like s.n.o show the difference between the two?
