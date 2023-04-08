From: "pbek" <pbek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: smartgithg
Date: Sat, 08 Apr 2023 10:15:20 +0000
Message-ID: <225278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225278
X-GitHub-Login: pbek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:

```bash
NIXPKGS_ALLOW_UNFREE=1 nix-env -iA nixos.smartgithg
```

### Build log

```
installing 'smartgithg-22.1.0'
these 2 derivations will be built:
  /nix/store/0ww874klvi2sl7l25nx944pdinj32hf1-smartgit-linux-22_1_0.tar.gz.drv
  /nix/store/6an10n9lvxmx1s3zxpj2i2i42m72n5yg-smartgithg-22.1.0.drv
building '/nix/store/0ww874klvi2sl7l25nx944pdinj32hf1-smartgit-linux-22_1_0.tar.gz.drv'...

trying https://www.syntevo.com/downloads/smartgit/smartgit-linux-22_1_0.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   250    0   250    0     0   4885      0 --:--:-- --:--:-- --:--:--  4807
100 38945    0 38945    0     0   490k      0 --:--:-- --:--:-- --:--:--  490k
error: hash mismatch in fixed-output derivation '/nix/store/0ww874klvi2sl7l25nx944pdinj32hf1-smartgit-linux-22_1_0.tar.gz.drv':
         specified: sha256-CcujqgvNvHK4Si1KJq3vRER3SID2XKPbOXL0zd+ezpU=
            got:    sha256-kgZzTFHGmhLl1F0Qi9Dyvr+rBLG51TCXadewvlKIE2Q=
error: 1 dependencies of derivation '/nix/store/6an10n9lvxmx1s3zxpj2i2i42m72n5yg-smartgithg-22.1.0.drv' failed to build
```

### Notify maintainers

@jraygauthier

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"

 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.105, NixOS, 22.11 (Raccoon), 22.11.3552.36adaa6aaa6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(root): `"nixos-22.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/225278
