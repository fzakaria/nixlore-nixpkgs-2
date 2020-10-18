From: "MattAMonroe" <MattAMonroe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] xrdc: add option to specify a log file location
Date: Sun, 18 Oct 2020 15:10:42 +0000
Message-ID: <100986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100986
X-GitHub-Login: MattAMonroe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

xrdc: add option to specify a log file location
adds the services.xrdc.logFile attribute to specify the location to use for the service logs
defaults to off (/dev/null) which is the current behavior

###### Motivation for this change
I'm having trouble getting xrdp working with Pantheon and not having logging for xrdp is making it very difficult to debug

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
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/100986
base-commit: 8310b5a38817d6f244c88d936776f323b7fd7522
