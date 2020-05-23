From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gnuradio: format arguments and inputs
Date: Sat, 23 May 2020 15:48:58 +0000
Message-ID: <88693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88693
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This PR is a trial at splitting https://github.com/NixOS/nixpkgs/pull/84401#issuecomment-633055424 into easier to review pieces. The changes here have no effect on the result of the gnuradio. As you can check for yourself with the following commands (assuming you have [hub](https://github.com/github/hub) installed).
```
nix show-derivation -f. gnuradio > /tmp/oldgnuradio.json
hub pr checkout 88693
nix show-derivation -f. gnuradio > /tmp/newgnuradio.json
diff /tmp/*gnuradio.json
```
Hence, I'm marking all of the items following as done because this isn't a real change.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [x] macOS
   - [x] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/88693
base-commit: cac4473b97834b48444e56bb2cec0771d1135725
