From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] libsurvive, monado, xrgears init
Date: Wed, 16 Dec 2020 05:33:53 +0000
Message-ID: <107001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107001
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`xrgears` worked with no trouble at all with `monado`

Run with the following after calibrating with `survive-cli`
```
nix-shell -p monado xrgears
monado-service &
xrgears
```
I am unable to test with SteamVR because of several
OpenXR/SteamVR issues. Hopefully having xrgears packaged will help in
resolving these.

- https://github.com/ValveSoftware/SteamVR-for-Linux/issues/412
- https://github.com/ValveSoftware/SteamVR-for-Linux/issues/413
- https://github.com/ValveSoftware/SteamVR-for-Linux/issues/95
- https://github.com/NixOS/nixpkgs/issues/92795

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/107001
base-commit: 83f741080e09c92f2a95da4ca54a1d24b19f9a41
