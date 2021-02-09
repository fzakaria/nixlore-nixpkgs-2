From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cryptography: 3.3.2 -> 3.4.2
Date: Tue, 09 Feb 2021 17:32:40 +0000
Message-ID: <112402.rc573086341@nixpkgs.nixlore.dev>
In-Reply-To: <112402.rc572280599@nixpkgs.nixlore.dev>
References: <112402@nixpkgs.nixlore.dev> <112402.rc572280599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112402#discussion_r573086341
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cryptography/default.nix b/pkgs/development/python-modules/cryptography/default.nix
> @@ -35,15 +34,13 @@ buildPythonPackage rec {
>      cffi
>    ];
>  
> -  buildInputs = [ openssl ]
> +  buildInputs = [ openssl setuptools-rust ]

@jonringer @FRidh should `setuptools-rust` be part of `nativeBuildInputs` or `buildInputs` now?
