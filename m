From: "DaveWM" <DaveWM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] 1config: init at 0.21.0
Date: Wed, 19 May 2021 19:12:38 +0000
Message-ID: <123716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123716
X-GitHub-Login: DaveWM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

To add the [1config](https://github.com/BrunoBonacci/1config) tool.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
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

###### Notes

The package installs 2 binaries, `1cfg` and `1cfg-ui-beta`. To test `1cfg`, you should be able to just run `1cfg LIST`. To test `1cfg-ui-beta`, you'll need some AWS creds set up in `~/.aws/credentials`, then run `1cfg-ui-beta` and navigate to `localhost:5300` in the browser.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/123716
base-commit: 7f6e0b37df660c2aa5f56044a53e1ac588c8aa33
