From: "seb314" <seb314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] jamulus: clarify gpl2Plus; update github owner
Date: Thu, 25 Mar 2021 06:48:11 +0000
Message-ID: <117558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117558
X-GitHub-Login: seb314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

license clarified according to e.g.
https://github.com/jamulussoftware/jamulus/issues/1330#issuecomment-805271880
as suggested by
https://github.com/NixOS/nixpkgs#issuecomment-804793871

the github owner of jamulus was apparently changed:
https://github.com/corrados/jamulus
redirects to
https://github.com/jamulussoftware/jamulus
now.
I assume that creating this redirect requires control
of the original account; so that we can infer that the
transfer is intentional and "authorized" (and the new
repo is not some malicious malware fork or something)

###### Motivation for this change

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/117558
base-commit: 77cf1c3445481e1563b9da5498356dcf7d8bf1cf
