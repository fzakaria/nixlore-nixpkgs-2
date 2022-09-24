From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/38] nixosTest: make modular
Date: Sat, 24 Sep 2022 12:11:11 +0000
Message-ID: <191540.rc979234652@nixpkgs.nixlore.dev>
In-Reply-To: <191540.patch.7cdc9bc34012@nixpkgs.nixlore.dev>
References: <191540@nixpkgs.nixlore.dev> <191540.patch.7cdc9bc34012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191540#discussion_r979234652
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/running-nixos-tests-interactively.section.md b/nixos/doc/manual/development/running-nixos-tests-interactively.section.md
> @@ -33,3 +35,15 @@ $ ./result/bin/nixos-test-driver --keep-vm-state
> [...]
> +The `.driverInteractive` attribute combines the regular test configuration with
> +definitions from the [`interactive` submodule](#opt-interactive). This gives you
> +a more usable, graphical, but slightly different configuration.
> +
> +You can add your own interactive-only test configuration by adding extra
> +configuration to the [`interactive` submodule](#opt-interactive).
> +
> +To run only the regular configuration, build the `<test>.driver` attribute

```suggestion
To run only the regular configuration interactively, build the `<test>.driver` attribute
```
