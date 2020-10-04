From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fahclient: 7.6.9 -> 7.6.13
Date: Sun, 04 Oct 2020 21:46:40 +0000
Message-ID: <99595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99595
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
@r-ryantm apparently missed the client

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
`/nix/store/rjgvcgry7j78h55z6lpxfd13bb40ayp8-fahclient-7.6.9	  370524984`
`/nix/store/q8jd1574izqnci0g8ga7x49j1a5rvg7v-fahclient-7.6.13	  370522632`
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

ping @zimbatm who merged the other 7.6.13 updates

---
GitHub: https://github.com/NixOS/nixpkgs/pull/99595
base-commit: a231baa23728be700fdb5f913b86a789be802677
