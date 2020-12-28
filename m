From: "q60" <q60@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] disfetch: init at 1.12
Date: Mon, 28 Dec 2020 16:07:37 +0000
Message-ID: <107811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107811
X-GitHub-Login: q60
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Disfetch is another *nix distro fetching program, but less complex. It is based on several principles
+ less code, more efficiency, more readability
+ simplicity
+ logos must be only 8 rows
+ using only coreutils, other built-ins, bash and nothing third-party
+ showing only main and needed system information

https://github.com/llathasa-veleth/disfetch

I am sorry for messing pull request up with force push.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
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
GitHub: https://github.com/NixOS/nixpkgs/pull/107811
base-commit: 90d95d451393d46712ebac906c13d1cdbd43de5a
