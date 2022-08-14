From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] feather-wallet: init at 2.1.0
Date: Sun, 14 Aug 2022 12:02:30 +0000
Message-ID: <186382.rc945278762@nixpkgs.nixlore.dev>
In-Reply-To: <186382.patch.8bce1f8890a4@nixpkgs.nixlore.dev>
References: <186382@nixpkgs.nixlore.dev> <186382.patch.8bce1f8890a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186382#discussion_r945278762
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/feather-wallet/default.nix b/pkgs/applications/blockchains/feather-wallet/default.nix
> @@ -0,0 +1,84 @@
> [...]
> +    randomx libgcrypt libgpg-error
> +    boost libunwind libsodium pcsclite
> +    zeromq hidapi rapidjson qrencode zbar expat
> +    libusb1 protobuf libzip git
> +  ];
> +
> +  patches = [
> +    ./config_fix.patch

A small comment here on why this patch is needed would be helpful :)
