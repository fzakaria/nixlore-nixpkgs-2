From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] neomutt: small fixes that should go to the next release's version bump
Date: Mon, 08 Jun 2020 15:28:53 +0000
Message-ID: <89813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89813
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

- Remove references to `.dev` outputs. See:
  - https://github.com/neomutt/neomutt/pull/2367
- Fix https://github.com/NixOS/nixpkgs/issues/86896 - remove old locale related workarounds for tests.
  - See: https://github.com/neomutt/neomutt/pull/2314 (cc @Ma27).
- Remove old workaround for failing rfc2047 tests.

###### Things done

I've done everything besides updating to the next version, because there isn't yet a release. I think it'd be proper to wait for it and do everything at once so that's why this is still a draft.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/89813
base-commit: bdae576bf14ba35673fe7625211eccd9aa89844f
