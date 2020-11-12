From: "djanatyn" <djanatyn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] xmountains: init at 2.1
Date: Thu, 12 Nov 2020 00:32:55 +0000
Message-ID: <103518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103518
X-GitHub-Login: djanatyn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
This is a fractal image generator for X11. The algorithms it uses are well documented.

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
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

I added a new license, `hpndSellVariant`, after identifying `copyright.h`.

There are no tags in the repository. The version (`2.10`) is taken from the latest commit:
```
$ git show --no-patch aa3bcbfed228adf3fff0fe4295589f13fc194f0b
commit aa3bcbfed228adf3fff0fe4295589f13fc194f0b (HEAD -> master, origin/master, origin/HEAD)
Author: Stephen Booth <s.booth@epcc.ed.ac.uk>
Date:   Fri Jul 24 11:12:21 2020 +0100

    Version 2.10
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/103518
base-commit: a94cc8dc921112051cd477e4ded922acfd254fbe
