From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/13] Update python3Packages.{markupsafe,jinja2,itsdangerous,werkzeug,flask,click}
Date: Wed, 02 Jun 2021 19:20:41 +0000
Message-ID: <125414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125414
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Palletsproject's recent releases dropped Python 2 support. When do we?

I need these updates for home-assistant.

Flask:
- https://github.com/pallets/flask/releases/tag/2.0.1
- https://github.com/pallets/flask/releases/tag/2.0.0

Jinja2
- https://github.com/pallets/jinja/releases/tag/3.0.1
- https://github.com/pallets/jinja/releases/tag/3.0.0

Werkzeug
- https://github.com/pallets/werkzeug/releases/tag/2.0.1
- https://github.com/pallets/werkzeug/releases/tag/2.0.0

Click
- https://github.com/pallets/click/releases/tag/8.0.1
- https://github.com/pallets/click/releases/tag/8.0.0

itsdangerous
- https://github.com/pallets/itsdangerous/releases/tag/2.0.1
- https://github.com/pallets/itsdangerous/releases/tag/2.0.0

markupsafe
- https://github.com/pallets/markupsafe/releases/tag/2.0.1
- https://github.com/pallets/markupsafe/releases/tag/2.0.0

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Added a release notes entry if the change is major or breaking
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/125414
base-commit: eca948da26737181b082f6f57bdc74db090bca22
