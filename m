From: "Vilsol" <Vilsol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: davinci-resolve
Date: Tue, 01 Aug 2023 13:02:36 +0000
Message-ID: <246565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/246565
X-GitHub-Login: Vilsol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build *davinci-resolve* using unstable repo

### Build log
```console
$ NIXPKGS_ALLOW_UNFREE=1 nix-shell '<nixpkgs-unstable>' -A davinci-resolve
these 7 derivations will be built:
  /nix/store/b1kzl0aarf4bpczclcinl12ci1rihwfk-davinci-resolve-src.zip.drv
  /nix/store/2aw1aqgziz7wysnq4f65y9rrbkjblh0z-davinci-resolve-18.1.4.drv
  /nix/store/jiljlc35xrli152jz7dcdi720q8ynnb8-davinci-resolve-usr-target.drv
  /nix/store/dgs57b9h04bwpzbs9rqrx92d3z453ky6-davinci-resolve-fhs.drv
  /nix/store/jk11snl6wqva44kw02hcb43gwm5yn1is-davinci-wrapper.drv
  /nix/store/km2vpxx40qw37h25nvwvz5gzs8m963a2-davinci-resolve-init.drv
  /nix/store/bqa3m0f7qxpjbpnqwps9khy2ykvb4hs7-davinci-resolve-bwrap.drv
building '/nix/store/b1kzl0aarf4bpczclcinl12ci1rihwfk-davinci-resolve-src.zip.drv'...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   915  100   915    0     0   4508      0 --:--:-- --:--:-- --:--:--  4529
error: hash mismatch in fixed-output derivation '/nix/store/b1kzl0aarf4bpczclcinl12ci1rihwfk-davinci-resolve-src.zip.drv':
         specified: sha256-yUKT1x5LrzdGLDZjZDeTvNgRAzeR+rn18AGY5Mn+5As=
            got:    sha256-ViVFfJVnGifli8ltvJ7QfLD4pK2BrZJDiGoNl3hwh6s=
error: 1 dependencies of derivation '/nix/store/2aw1aqgziz7wysnq4f65y9rrbkjblh0z-davinci-resolve-18.1.4.drv' failed to build
error: 1 dependencies of derivation '/nix/store/jiljlc35xrli152jz7dcdi720q8ynnb8-davinci-resolve-usr-target.drv' failed to build
error: 1 dependencies of derivation '/nix/store/jk11snl6wqva44kw02hcb43gwm5yn1is-davinci-wrapper.drv' failed to build
error: 1 dependencies of derivation '/nix/store/dgs57b9h04bwpzbs9rqrx92d3z453ky6-davinci-resolve-fhs.drv' failed to build
error: 1 dependencies of derivation '/nix/store/bqa3m0f7qxpjbpnqwps9khy2ykvb4hs7-davinci-resolve-bwrap.drv' failed to build

```
### Notify maintainers

@jshcmpbll

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.4.1-zen1, NixOS, 23.05 (Stoat), 23.05pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(vilsol): `""`
 - channels(root): `"nixos-23.05, nixos-unstable, nixpkgs-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/246565
