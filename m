From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] mkgmap: 4432 -> 4565
Date: Wed, 08 Jul 2020 00:08:47 +0000
Message-ID: <92666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92666
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
* [Changelog](https://pastebin.com/7yY7yEkC) (svn log -r 4432:4565)
* enable tests
* add [mkgmap-splitter](http://www.mkgmap.org.uk/doc/splitter.html)

###### Things done
- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [x] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
```sh
$ nix path-info -Sh ./result
/nix/store/0rk5280sd8ayj3jv2x904iqv24jhpvkk-mkgmap-4432	 221.0M
$ nix path-info -Sh ./result
/nix/store/gvzyalifpaybidmjr06qap6hpmni4rcl-mkgmap-4565	 220.0M
$ nix path-info -Sh ./result
/nix/store/v3gdks6bff4f9q8gx7dr11ri1z9yij9f-splitter-597	 218.3M
```
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/92666
base-commit: 5475b848597334cf2e0aa312fc232af78fa6c5c5
