From: "djanatyn" <djanatyn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] hhexen: init at 1.6.3
Date: Mon, 25 Jan 2021 16:52:21 +0000
Message-ID: <110792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110792
X-GitHub-Login: djanatyn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

`hhexen` is a modern engine for playing Hexen:
> [Hacked Hexen] based on K.Robillard's Linux Hexen engine, is finally being finished after Dan left it in limbo for a while. New stuff includes midi, screenshots, bug-fixes, transparent maps, and extensive C fixes allowing for OS and CPU portability.

It offers a substantial visual upgrade over some existing Hexen engines in nixpkgs.

`chocolate-hexen`:
![chocolate-hexen screenshot](https://gateway.pinata.cloud/ipfs/QmeiWHPEkjVXa5jakacBzdTpWRvWFfm6ys4Q5avQsz5PQo)

`hhexen`:
![hhexen screenshot](https://gateway.pinata.cloud/ipfs/QmQJQdDVrgFMPwv1sKfQV8Fy8VN8BfLViw48592fYuvmeD)

This is a different engine from than the one mentioned in https://github.com/NixOS/nixpkgs/pull/75468.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [X] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/110792
base-commit: 67fabbc7c3371ecfa4c32d9160976a5f129b4ede
