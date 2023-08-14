From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/42] Clean up contributing documentation
Date: Mon, 14 Aug 2023 17:08:21 +0000
Message-ID: <245243.rc1293745401@nixpkgs.nixlore.dev>
In-Reply-To: <245243.rc1293439534@nixpkgs.nixlore.dev>
References: <245243@nixpkgs.nixlore.dev> <245243.rc1293439534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245243#discussion_r1293745401
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/README.md b/pkgs/README.md
> @@ -0,0 +1,837 @@
> [...]
> +## Package tests
> +
> +To run the main types of tests locally:
> +
> +- Run package-internal tests with `nix-build --attr pkgs.PACKAGE.passthru.tests`
> +- Run [NixOS tests](https://nixos.org/manual/nixos/unstable/#sec-nixos-tests) with `nix-build --attr nixosTest.NAME`, where `NAME` is the name of the test listed in `nixos/tests/all-tests.nix`
> +- Run [global package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests) with `nix-build --attr tests.PACKAGE`, where `PACKAGE` is the name of the test listed in `pkgs/test/default.nix`
> +- See `lib/tests/NAME.nix` for instructions on running specific library tests

Good point, I'd like to defer that to the future when I get to cleaning up the pull request template and the its corresponding section
