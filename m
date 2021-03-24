From: "endorama" <endorama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] go-task: rename executable to `task`
Date: Wed, 24 Mar 2021 10:49:35 +0000
Message-ID: <117455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117455
X-GitHub-Login: endorama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

As discussed in #116555 the `postInstall` hook renaming the executable to `go-task` is not needed anymore and can be safely removed.

After this commit the `go-task` executable will be available as `task`.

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
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

I tried following the [reviewer docs](https://nixos.org/manual/nixpkgs/unstable/#chap-reviewing-contributions) but noticed that a PR is needed. I'm not really sure how to perform most of the actions stated above (given that I'm not using NixOS but `home-manager` on elementary).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/117455
base-commit: 0ad1d526dc302d010dea89e085c9e407f6535b3d
