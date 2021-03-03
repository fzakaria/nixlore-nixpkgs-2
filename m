From: "loewenheim" <loewenheim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] kakoune.cr: init at unstable-2021-04-30
Date: Wed, 03 Mar 2021 18:44:56 +0000
Message-ID: <115011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115011
X-GitHub-Login: loewenheim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
I would like to have [kakoune.cr](https://github.com/alexherbo2/kakoune.cr) in `nixpkgs`.

This is still a draft; it doesn't build for reasons that are a mystery to me. To be more concrete, when it gets to the building phase, this happens:
```shell
Resolving dependencies
Could not find commit a5df8025fd3ab182ae2511d525f708cbbe0ed43a for shard "fifo" in the repository https://github.com/alexherbo2/fifo.cr.git
```
I don't understand what "could not find commit" is supposed to mean. As far as I can tell it's set up exactly like `crystal2nix`, which builds without issue.

@alexherbo2 @manveru @peterhoeg
###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/115011
base-commit: b78ece588c779013953a775954e0b9694b1d6150
