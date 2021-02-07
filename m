From: "nixbitcoin" <nixbitcoin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nbxplorer: 2.1.46 -> 2.1.49 & btcpayserver: 1.0.5.9 -> 1.0.6.8
Date: Sun, 07 Feb 2021 18:23:37 +0000
Message-ID: <112319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112319
X-GitHub-Login: nixbitcoin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Update nbxplorer and btcpayserver

Note: I had to manually edit `{3E7D4925-0CA6-4A86-87BA-5BD00E5AA4A5} = {1FC7F660-ADF1-4D55-B61A-85C6AB083C33}` out of `btcpayserver.sln` because it was causing
```
/tmp/btcpayserver-src.XXX/btcpayserver.sln(281): Solution file error MSB5023: Error parsing the nested project section in solution file. A project with the GUID "{3E7D4925-0CA6-4A86-87BA-5BD00E5AA4A5}" is listed as being nested under project "{1FC7F660-ADF1-4D55-B61A-85C6AB083C33}", but does not exist in the solution.
```
Maybe @erikarvstedt can take a look

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/112319
base-commit: 1733a19b0283903e291b7c817b4af6b07681fac8
