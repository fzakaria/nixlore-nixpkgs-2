From: "jaredramirez" <jaredramirez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Run elm update script
Date: Mon, 19 Oct 2020 18:47:20 +0000
Message-ID: <101085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101085
X-GitHub-Login: jaredramirez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ran the elm update script

elm-language-server 1.13.1
create-elm-app 5.9.0

Very similar to https://github.com/NixOS/nixpkgs/pull/99671

###### Motivation for this change
Upgrade elm-language-server, current nixpkg version elm-language-server had a bug that caused it to fail in vim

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

@turboMaCk - You were @'d in the [last elm pr](https://github.com/NixOS/nixpkgs/pull/99671), so I'm mentioning you here too!

---
GitHub: https://github.com/NixOS/nixpkgs/pull/101085
base-commit: c7fb650893da8d81678c0544122f8d4a7906b992
