From: "Hvassaa" <Hvassaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] touchegg: 1.1.1 -> 2.0.8
Date: Mon, 15 Mar 2021 09:42:50 +0000
Message-ID: <116393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116393
X-GitHub-Login: Hvassaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Side note
This is my first PR to nixpkgs, so sorry if I am doing anything wrong! Also, if possible, I would like to maintain this package, but I do not know if there are any specific requirements to becoming a maintainer? Thanks.

###### Motivation for this change
Since touchegg started receiving updates again, the current touchegg in nixpkgs is quite outdated.

###### Things done

There has been done some work upstream to make it possible to build on NixOS. See

* [Discussion at discourse](https://discourse.nixos.org/t/creating-a-simple-derivation-for-touchegg-but-the-binary-returns-an-error/11801)
* [PR on the touchegg project](https://github.com/JoseExposito/touchegg/pull/467)

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] (Found no tests) Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] (Found no packages that depended on touchegg with `grep -rnw '/path/to/nixpkgs/' -e 'touch.gg'`) Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/116393
base-commit: 4d56318fcaf4046e62eb1b1177e584db994f2ade
