From: "fkarg" <fkarg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tor-Browser does not build
Date: Wed, 10 Jun 2020 18:41:38 +0000
Message-ID: <90081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90081
X-GitHub-Login: fkarg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**To Reproduce**
```
$ nix-env -iA nixos.tor-browser-bundle-bin
installing 'tor-browser-bundle-bin-9.5'
these derivations will be built:
  /nix/store/vj515gymxk8m9lfs150zg1c1w8fyri6c-tor-browser-linux64-9.5_en-US.tar.xz.drv
  /nix/store/6p0kbxnz69q7v6k0saa22sd657kp54xm-tor-browser-bundle-bin-9.5.drv
building '/nix/store/vj515gymxk8m9lfs150zg1c1w8fyri6c-tor-browser-linux64-9.5_en-US.tar.xz.drv'...

trying http://tarballs.nixos.org/sha256/0l4fz2zkgwv2qniia4nv53a4pd79hfbgb66jn68r44diails1z08
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0   205    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
100 10389    0 10389    0     0  56156      0 --:--:-- --:--:-- --:--:-- 56156
hash mismatch in fixed-output derivation '/nix/store/7bfcnpin6lyy23glkwbpy0r4gh1p1jqq-tor-browser-linux64-9.5_en-US.tar.xz':
  wanted: sha256:0l4fz2zkgwv2qniia4nv53a4pd79hfbgb66jn68r44diails1z08
  got:    sha256:1fkk1k12ik81pywfi9lnn7mmqcvyl0f7is48dis1qbnjn9x3j0vp
cannot build derivation '/nix/store/6p0kbxnz69q7v6k0saa22sd657kp54xm-tor-browser-bundle-bin-9.5.drv': 1 dependencies couldn't be built
error: build of '/nix/store/6p0kbxnz69q7v6k0saa22sd657kp54xm-tor-browser-bundle-bin-9.5.drv' failed
```

**Expected behavior**
A working installation of the tor browser bundle

**Notify maintainers**
@offlinehacker @matejc @doublec 

**Metadata**
```
$ nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 5.6.15, NixOS, 20.03.2107.70717a337f7 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.6`
 - channels(root): `"nixos-20.03.2107.70717a337f7"`
 - channels(fkarg): `"nixos-20.03.2107.70717a337f7, nixpkgs-20.09pre228622.029a5de0839"`
 - nixpkgs: `/home/fkarg/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/90081
