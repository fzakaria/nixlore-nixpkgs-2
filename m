From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] grafana-loki: 2.0.0 -> 2.1.0
Date: Fri, 25 Dec 2020 02:03:24 +0000
Message-ID: <107554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107554
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
upgrade loki to latest version

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [X] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

Here is the result of nix path-info after
`/nix/store/g86z7wl67kq2vr9c25ip5l8sn92qwyw7-grafana-loki-2.1.0    442635888`

@WilliButz  
@globin  @mmahut 
When you have a moment, please check

I've removed the patch as it was for version 1.6 and the issue is now closed

I've used nixfmt so there is a slight change in the format of the topline, I hope that's not a problem

---
GitHub: https://github.com/NixOS/nixpkgs/pull/107554
base-commit: 4c0f6b3c81f02330f392d7f7b4f3d53620afa7c1
