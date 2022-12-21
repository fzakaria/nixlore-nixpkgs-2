From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/activation/bootspec: fix document output path
Date: Wed, 21 Dec 2022 22:29:31 +0000
Message-ID: <207157.rc1054891196@nixpkgs.nixlore.dev>
In-Reply-To: <207157.rc1054890630@nixpkgs.nixlore.dev>
References: <207157@nixpkgs.nixlore.dev> <207157.rc1054890630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207157#discussion_r1054891196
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

https://logs.nix.ci/?attempt_id=4d0b879d-f2a0-4110-987e-ff629ee45925&key=nixos%2Fnixpkgs.207157 :thinking:
