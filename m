From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/35] nixosTest matrix (prev also modularity, option docs)
Date: Mon, 11 Jul 2022 09:45:08 +0000
Message-ID: <176557.rc917742750@nixpkgs.nixlore.dev>
In-Reply-To: <176557.rc917737259@nixpkgs.nixlore.dev>
References: <176557@nixpkgs.nixlore.dev> <176557.rc917737259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176557#discussion_r917742750
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/writing-nixos-tests.section.md b/nixos/doc/manual/development/writing-nixos-tests.section.md
> @@ -34,7 +37,64 @@ when switching between consoles, and so on. An interesting multi-node test is
> [...]
> +```nix
> +  hostname = runTest { imports = [ ./hostname.nix ]; defaults.networking.firewall.enable = false; };
> +```
> +
> +You can run a test with attribute name `mytest` in `nixos/tests/all-tests.nix` by invoking:
> +
> +```shell
> +nix-build -A nixosTests.mytest

:+1: , thanks!
