From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [20.09] python38Packages.scrapy-fake-useragent: fix build
Date: Wed, 21 Oct 2020 19:43:11 +0000
Message-ID: <101275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101275
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

backport to `release-20.09` of 71e7f74ca669e6ed16833a63201d98f70462219d, which entered `master` as part of PR #99513

###### Motivation for this change

ZHF: #97479

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix run nixpkgs.nixpkgs-
review -c nixpkgs-review wip -b release-20.09`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
  - (there are none)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
  - Is `license = licenses.bsd3;` correct? Looks like the license was changed to MIT in alecxe/scrapy-fake-useragent@0ea76148be2b9366bb97853a36942d93d73ef663, which precedes alecxe/scrapy-fake-useragent@59c20d38c58c76618164760d546aa5b989a79b8b (the commit used for 1.4.4 here)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/101275
base-commit: 2d6b0921b6d8960b3b1c617825fadb528557fe35
