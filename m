From: "neosimsim" <neosimsim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] agda.withPackages: use GHC with ieee754 as default
Date: Fri, 22 Jan 2021 15:38:18 +0000
Message-ID: <110501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110501
X-GitHub-Login: neosimsim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
As mentioned in the package description of ieee on Hackage,
ieee is deprecated in favor of ieee754.

###### Things done
Change default `ghcWithPackages` in `agda.withPackages`.

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [x] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
    See "Hello World" in [nixos/tests/agda.nix](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests/agda.nix)
- [x] Ensured that relevant documentation is up to date

---
GitHub: https://github.com/NixOS/nixpkgs/pull/110501
base-commit: 8ef056ba72657af59426ecb278ace792366146c5
