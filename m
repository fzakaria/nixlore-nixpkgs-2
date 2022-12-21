From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/activation/bootspec: fix document output path
Date: Wed, 21 Dec 2022 22:28:44 +0000
Message-ID: <207157.rc1054890630@nixpkgs.nixlore.dev>
In-Reply-To: <207157.patch.6d2577b9dffa@nixpkgs.nixlore.dev>
References: <207157@nixpkgs.nixlore.dev> <207157.patch.6d2577b9dffa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207157#discussion_r1054890630
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -96,6 +96,7 @@ in {
>    blockbook-frontend = handleTest ./blockbook-frontend.nix {};
>    blocky = handleTest ./blocky.nix {};
>    boot = handleTestOn ["x86_64-linux" "aarch64-linux"] ./boot.nix {};
> +  bootspec = handleTestOn ["x86_64-linux" "aarch64-linux"] ./bootspec.nix {};

Not quire sure aarch64-linux is correct here; ofborg seems to have choked on it (maybe it can't run _all_ of the tests?)
