From: "tnias" <tnias@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] libmodsecurity bump version and fix CVE-2020-15598
Date: Mon, 14 Sep 2020 21:09:26 +0000
Message-ID: <98005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98005
X-GitHub-Login: tnias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

I am using this software and there are patches.

There is a dispute whether this is a vuln or not:
- https://coreruleset.org/20200914/cve-2020-15598/
- https://www.trustwave.com/en-us/resources/blogs/spiderlabs-blog/modsecurity-regular-expressions-and-disputed-cve-2020-15598/
- NIST has not published anything yet: https://nvd.nist.gov/vuln/detail/CVE-2020-15598
- related upstream issue: https://github.com/SpiderLabs/ModSecurity/issues/2401

###### Things done

Bumped the version. Applied the patch. Rebuilt the server. The website is still working and modsecurity still blocks shady requests.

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

CC maintainer: @Izorkin

---
GitHub: https://github.com/NixOS/nixpkgs/pull/98005
base-commit: 9d60354faee3ec42fccd724fa795ac2f64bef82d
