From: "iwanb" <iwanb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Re-add Transcribe, version 9.00
Date: Mon, 03 May 2021 20:14:37 +0000
Message-ID: <121617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121617
X-GitHub-Login: iwanb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Transcribe was dropped by 5e8db8802bda69a09b58a66c7af0dcb57b77d6f5, I use it so I would like to add it back.

https://www.seventhstring.com/xscribe/overview.html

###### Things done

I asked the author of Transcribe to put the archives at a URL with the version, this should prevent the package from breaking unexpectedly in the future.
I basically reverted the change and fixed the URL and hash.

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ X] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/121617
base-commit: 7cb76200088f45cd24a9aa67fd2f9657943d78a4
