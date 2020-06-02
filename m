From: "patrl" <patrl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] exult: 1.4.9rc1 -> 1.6
Date: Tue, 02 Jun 2020 15:03:25 +0000
Message-ID: <89364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89364
X-GitHub-Login: patrl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Update exult to verion 1.6.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

Some notes:
- As far as I can see, the patch is now unnecessary, so I've removed it. 
- exult is now built against SDL2.
- I've removed `makeFlags`, since it was resulting in a nested dir structure in the nix store.

pinging: @edolstra

---
GitHub: https://github.com/NixOS/nixpkgs/pull/89364
base-commit: 80c458bbc72ca23f84453b20af381aede193fff9
