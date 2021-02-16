From: "maxhbr" <maxhbr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] gopass-jsonapi: init at 1.11.1
Date: Tue, 16 Feb 2021 07:46:43 +0000
Message-ID: <113273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113273
X-GitHub-Login: maxhbr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Gopass was split up into multiple packages extracting `gopass-jsonapi` (see https://github.com/gopasspw/gopass/blob/master/docs/setup.md#filling-in-passwords-from-browser). This adds the binary as an independent package. It is necessary for browser gopass integration via gopassbridge (see e.g. https://github.com/maxhbr/myconfig/blob/e3bab467f7f5c17eb9e70034c07445da6503739a/modules/services.xserver.programs.firefox.hm.nix#L12-L25) 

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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/113273
base-commit: bf11a28bd3abc5fdd6e830bceff7dd06daa72d73
