From: "con-f-use" <con-f-use@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] mcomix3: init at 20201123
Date: Wed, 25 Nov 2020 16:22:12 +0000
Message-ID: <104908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104908
X-GitHub-Login: con-f-use
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
The [original mcomix](https://sourceforge.net/projects/mcomix/) used to be in nixpkgs, but became unmaintained and is not Python 3 compatible. It was subsequently [removed](https://github.com/NixOS/nixpkgs/commit/28d42831217fb8661c3b7a5756998326f0605360). Debian, Archlinux, Fedora and others have switched to it's actively maintained Python 3 fork, [mcomix3](https://github.com/multiSnow/mcomix3). This PR packages mcomix3 for nixpkgs.

It is @con-f-use first contribution to nixpkgs, so apologies for any errors or breach of protocol. 

Closes #75028.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/104908
base-commit: aed05677379b8fd76de398faecd97694f6115cd2
