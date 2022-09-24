From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/38] nixosTest: make modular
Date: Sat, 24 Sep 2022 12:14:32 +0000
Message-ID: <191540.rc979235054@nixpkgs.nixlore.dev>
In-Reply-To: <191540.patch.3ce417937435@nixpkgs.nixlore.dev>
References: <191540@nixpkgs.nixlore.dev> <191540.patch.3ce417937435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191540#discussion_r979235054
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/writing-nixos-tests.section.md b/nixos/doc/manual/development/writing-nixos-tests.section.md
> @@ -34,7 +37,65 @@ when switching between consoles, and so on. An interesting multi-node test is
> [...]
> +```nix
> +# regular nix
> +let nixos-lib = import (nixpkgs + "/nixos/lib") { };
> +in
> +```
> +
> +```nix
> +# flake

The Nixpkgs manual does not refer to flakes at all, and I wonder if we should keep it consistent here as well.

I'm inclined to await a community wide call to migrate to flakes and until then do not add scattered bits.
