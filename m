From: "Luabee" <Luabee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] displaylink: 5.2.14 -> 5.3.1
Date: Fri, 19 Jun 2020 22:31:32 +0000
Message-ID: <91129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91129
X-GitHub-Login: Luabee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

##### Motivation for this change
DisplayLink driver is failing to build on my device. Found this:

>@Luc45 Just something I noticed in your combinations of tries, DisplayLink 5.2.14 does not work with evdi 1.7.0.  You need the latest DisplayLink drivers which is 5.3.1 if you are installing evdi 1.7.0.

_Originally posted by @elguero in https://github.com/DisplayLink/evdi/issues/199#issuecomment-628134194_

I don't know how to test this change. I'm trying to get it to build on my own device. How can I use my local nixpkgs over the nixos channel?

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
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/91129
base-commit: 5460cc93c4e98091c4a24b915a64e8433a3efefe
