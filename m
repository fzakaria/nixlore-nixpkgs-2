From: "nixbitcoin" <nixbitcoin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] btcpayserver: 1.0.7.0 -> 1.0.7.2
Date: Fri, 02 Apr 2021 11:17:59 +0000
Message-ID: <118311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118311
X-GitHub-Login: nixbitcoin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

Contains urgent security updates: https://github.com/btcpayserver/btcpayserver/releases/tag/v1.0.7.1

 You can run the tests with this [self-contained script](https://gist.github.com/nixbitcoin/b43ba6b7976454b6439191bc88780fd3).

@erikarvstedt

---
GitHub: https://github.com/NixOS/nixpkgs/pull/118311
base-commit: 905ecb920edc73922beea028adf3b139f96f3bd6
