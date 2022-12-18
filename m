From: "aaqaishtyaq" <aaqaishtyaq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] iay: init at 0.4.0
Date: Sun, 18 Dec 2022 13:10:58 +0000
Message-ID: <206688.rc1051597943@nixpkgs.nixlore.dev>
In-Reply-To: <206688.rc1051595839@nixpkgs.nixlore.dev>
References: <206688@nixpkgs.nixlore.dev> <206688.rc1051595839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206688#discussion_r1051597943
X-GitHub-Login: aaqaishtyaq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/iay/default.nix b/pkgs/tools/misc/iay/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  version = "0.4.0";
> +
> +  buildInputs = lib.optionals stdenv.isDarwin [
> +    Security
> +    Foundation
> +    Cocoa
> +  ]
> +  ++ [ openssl pkg-config ]

Sure.
