From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python310Packages.flask-limiter
Date: Wed, 23 Aug 2023 15:02:48 +0000
Message-ID: <250994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250994
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build python310Packages.flask-limiter

### Build log

```
building '/nix/store/b1fbwbfzrcwpm00nxyh92bjyvc6kijjm-source.drv'...

trying https://github.com/alisaifee/flask-limiter/archive/refs/tags/3.3.1.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:--  0:00:01 --:--:--     0
100  306k    0  306k    0     0  84428      0 --:--:--  0:00:03 --:--:--  195k
unpacking source archive /tmp/nix-build-source.drv-5/3.3.1.tar.gz
error: hash mismatch in fixed-output derivation '/nix/store/b1fbwbfzrcwpm00nxyh92bjyvc6kijjm-source.drv':
         specified: sha256-YDVZ/dD+TRJEnJRTRmGEB6EIkK5eQ5MdXh8FideoVDQ=
            got:    sha256-UtmMd180bwFm426YevARq6r7DL182dI7dGAUPFKLWuM=
note: keeping build directory '/tmp/nix-build-source.drv-5'
error: 1 dependencies of derivation '/nix/store/ca00n4b21kvcxwpxw2qgbz8689v276hi-python3.10-flask-limiter-3.3.1.drv' failed to build
```

### Additional context

Looks like the source file has changed. Does anyone have the previous file available in order to figure out what was changed?

### Notify maintainers

@fabaff 

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.0-78-generic, Ubuntu, 22.04.3 LTS (Jammy Jellyfish), nobuild`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.6.0`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/root/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/250994
