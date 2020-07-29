From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] wine: 5.0.0 -> 5.0.1, wine{Unstable,Staging}: 5.12 -> 5.13
Date: Wed, 29 Jul 2020 05:04:13 +0000
Message-ID: <94137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94137
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

https://www.winehq.org/announce/5.13
https://www.winehq.org/announce/5.0.1

https://www.phoronix.com/scan.php?page=news_item&px=Wine-5.13-Released

Also removes the disabling of xact_initial--
I'm not sure entirely what motivated us disabling it,
but optimistically re-enabling in response to finding this in the notes:

> include: Correct a spelling error in the definition of IXACT3Engine_Initialize.

Feedback from anyone who knows more about it or can test is appreciated!

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/94137
base-commit: 65eab104a34d7db8f847d21f9c783a5f192b0f18
