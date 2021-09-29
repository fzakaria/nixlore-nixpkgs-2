From: "keysmashes" <keysmashes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: minetime: is broken
Date: Wed, 29 Sep 2021 23:08:44 +0000
Message-ID: <139974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139974
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`minetime` is "no longer maintained" or distributed, and the releases are unavailable: https://github.com/marcoancona/MineTime

### Steps To Reproduce
```console
$ NIXPKGS_ALLOW_UNFREE=1 nix run nixos.minetime
builder for '/nix/store/ss3y1594is71md9mm1n5wv2fl5p0f0g5-minetime-1.8.10.AppImage.drv' failed with exit code 1; last 7 log lines:

  trying https://github.com/marcoancona/MineTime/releases/download/v1.8.10/minetime-1.8.10.AppImage
    % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                   Dload  Upload   Total   Spent    Left  Speed
    0     9    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  curl: (22) The requested URL returned error: 404
  error: cannot download minetime-1.8.10.AppImage from any mirror
cannot build derivation '/nix/store/5kwhxj5xbbyiffmm93sxmm1fv7nv3k8i-minetime-1.8.10-extracted.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/pgads95zjaa2mv41b8zw42gydhar8v3n-minetime-patchelf.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/m0imlydzc0wi075jldzfmag3qwqjsg3w-minetime-1.8.10-init.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/08bvpvc6kg2276j6g68vknpav1bwhqhh-minetime-1.8.10.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/a7wmz585hsrv3yq59b4si2m73jwn1wki-minetime-1.8.10.drv': 1 dependencies couldn't be built
[3 built (1 failed), 0.0 MiB DL]
error: build of '/nix/store/a7wmz585hsrv3yq59b4si2m73jwn1wki-minetime-1.8.10.drv' failed
```
### Notify maintainers

@dtzWill

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.63, NixOS, 21.05.3065.b3083bc6933 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.15`
 - channels(ash): `"home-manager-21.05, nixos-unstable-21.11pre318500.51bcdc4cdaa"`
 - channels(root): `"nixos-21.05.3065.b3083bc6933"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/139974
