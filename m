From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3.pkgs.cmsis-pack-manager: 0.4.0 -> 0.5.2; python3.pkgs.pyocd: 0.34.1 -> 0.34.3
Date: Thu, 16 Feb 2023 11:28:17 +0000
Message-ID: <216150.rc1108348893@nixpkgs.nixlore.dev>
In-Reply-To: <216150.patch.a69bc7a6ae6b@nixpkgs.nixlore.dev>
References: <216150@nixpkgs.nixlore.dev> <216150.patch.a69bc7a6ae6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216150#discussion_r1108348893
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cmsis-pack-manager/default.nix b/pkgs/development/python-modules/cmsis-pack-manager/default.nix
> @@ -1,78 +1,58 @@
> [...]
>      inherit src;
> -
> -    buildInputs = lib.optionals stdenv.isDarwin [
> -      Security
> -    ];
> -
> -    sourceRoot = "${pname}-${version}/rust";
> -    cargoLock.lockFile = ./Cargo.lock;

Think I forgot to delete this.  Will fix later.
