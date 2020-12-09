From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] osm2pgsql: 1.3.0 -> 1.4.0
Date: Wed, 09 Dec 2020 13:26:13 +0000
Message-ID: <106446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106446
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

- [Upstream release](https://github.com/openstreetmap/osm2pgsql/releases/tag/1.4.0) ([news entry](https://osm2pgsql.org/news/2020/12/07/release-1.4.0.html) on new website https://osm2pgsql.org)
- new project website https://osm2pgsql.org

###### Note on upstream man page build changes

The man page is now [maintained in Markdown](https://github.com/openstreetmap/osm2pgsql/blob/1.4.0/docs/osm2pgsql.md) and converted with Pandoc, but as the [compiled version of the man page is checked into the repo](https://github.com/openstreetmap/osm2pgsql/blob/1.4.0/docs/osm2pgsql.1) by upstream, we don't need to do that conversion as part of our build and the derivation doesn't have to depend on Pandoc. See README.md of [upstream's `docs/` subdir](https://github.com/openstreetmap/osm2pgsql/tree/1.4.0/docs).

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/106446
base-commit: 35d4f19991da017e993912d05be51fb07edc574f
