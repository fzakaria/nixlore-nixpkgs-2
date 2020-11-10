From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] maestral-gui: 1.2.1 -> 1.2.2
Date: Tue, 10 Nov 2020 17:35:23 +0000
Message-ID: <103327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103327
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Upstream update.

###### Things done

```
$ nix-shell -p nixpkgs-review --run "nixpkgs-review wip"
[...]
4 package updated:
maestral (1.2.1 → 1.2.2) maestral-qt (1.2.1 → 1.2.2) python3.7-maestral (1.2.1 → 1.2.2) python3.8-maestral (1.2.1 → 1.2.2)
[...]
3 package built:
maestral maestral-gui python37Packages.maestral
```

I'm not sure why it doesn't do the python38Python variant?

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/103327
base-commit: 595cdb413fad302d39cbd26a407a9a96c12ebe63
