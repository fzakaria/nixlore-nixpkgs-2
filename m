From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-driver: normalize the python entrypoint
Date: Mon, 15 Nov 2021 20:04:15 +0000
Message-ID: <125979.rc749643363@nixpkgs.nixlore.dev>
In-Reply-To: <125979.patch.926fb9396881@nixpkgs.nixlore.dev>
References: <125979@nixpkgs.nixlore.dev> <125979.patch.926fb9396881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125979#discussion_r749643363
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/running-nixos-tests-interactively.section.md b/nixos/doc/manual/development/running-nixos-tests-interactively.section.md
> @@ -5,7 +5,7 @@ when developing or debugging a test:
>  
>  ```ShellSession
>  $ nix-build nixos/tests/login.nix -A driverInteractive
> -$ ./result/bin/nixos-test-driver
> +$ ./result/bin/nixos-test-driver --interactive

What's the point of having a `driverInteractive` attribute if you still have to pass a flag to make it interactive? At the very least, the `driverInteractive` attribute should add the new `--interactive` flag.
