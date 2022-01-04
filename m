From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-driver: also passthru driverInteractive
Date: Tue, 04 Jan 2022 12:24:29 +0000
Message-ID: <153273.rc778041791@nixpkgs.nixlore.dev>
In-Reply-To: <153273.patch.d4dc638d77fc@nixpkgs.nixlore.dev>
References: <153273@nixpkgs.nixlore.dev> <153273.patch.d4dc638d77fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153273#discussion_r778041791
X-GitHub-Login: roberth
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

It's a little surprising that this isn't the default for the interactive variant. Not necessarily in scope for this PR I guess.
