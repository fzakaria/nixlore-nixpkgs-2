From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] openxray: 558 -> 730
Date: Sat, 11 Jul 2020 21:11:20 +0000
Message-ID: <92962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92962
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The path has changed in this build
You need to do
```
ln -s ~/.local/share/Steam/steamapps/common/Stalker\ Call\ of\ Pripyat ~/.local/share/GSC\ Game\ World/S.T.A.L.K.E.R.\ -\ Call\ of\ Pripyat
```
```
~ > ls -la ~/.local/share/GSC\ Game\ World/
S.T.A.L.K.E.R. - Call of Pripyat' -> '/home/gnidorah/.local/share/Steam/steamapps/common/Stalker Call of Pripyat'
S.T.A.L.K.E.R.ltx
```
And remeber abount OpenGL 4.5 requirement, otherwise you will get error
`Could not create drawing context: Could not create GL context: GLXBadFBConfig`

cc @shatsky

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/92962
base-commit: abaf8a9bf0e54d94871e2a837432b7e013ab8cfc
