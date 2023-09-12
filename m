From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: mpfi
Date: Tue, 12 Sep 2023 19:15:15 +0000
Message-ID: <254809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/254809
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build `mpfi`

### Build log

```
building '/nix/store/qgnqv0sw8lmg33sp6cldjx0ifs4xlfyz-mpfi-1.5.4.tgz.drv'...

trying https://gforge.inria.fr/frs/download.php/file/38111/mpfi-1.5.4.tgz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0   162    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 403
error: cannot download mpfi-1.5.4.tgz from any mirror
```

### Additional context

The download URL seems to be dead. Maybe it's related to other restructuring on INRIA infrastructure (see e.g. https://github.com/NixOS/nixpkgs/pull/252997).

### Notify maintainers

@7c6f434c 

### Metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.0-82-generic, Ubuntu, 22.04.3 LTS (Jammy Jellyfish), nobuild`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.6.0`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/root/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/254809
