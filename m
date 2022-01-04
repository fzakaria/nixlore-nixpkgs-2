From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-driver: also passthru driverInteractive
Date: Tue, 04 Jan 2022 13:47:11 +0000
Message-ID: <153273.rc778092931@nixpkgs.nixlore.dev>
In-Reply-To: <153273.rc778041791@nixpkgs.nixlore.dev>
References: <153273@nixpkgs.nixlore.dev> <153273.rc778041791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153273#discussion_r778092931
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/running-nixos-tests-interactively.section.md b/nixos/doc/manual/development/running-nixos-tests-interactively.section.md
> @@ -4,19 +4,19 @@ The test itself can be run interactively. This is particularly useful
>  when developing or debugging a test:
>  
>  ```ShellSession
> -$ nix-build nixos/tests/login.nix -A driverInteractive
> +$ nix build -f . nixosTests.login.driverInteractive
>  $ ./result/bin/nixos-test-driver --interactive

(I don't like the name "driverInteractive" in general, since the "non-interactive" regular driver also supports the `--interactive` flag...)
