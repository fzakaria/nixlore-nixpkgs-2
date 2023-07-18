From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: dvc
Date: Tue, 18 Jul 2023 11:09:05 +0000
Message-ID: <244148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244148
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build *X*

### Build log
```
 nix-shell -p dvc
these 2 derivations will be built:
  /nix/store/b47hm2bp5zzxjm3ggjmyphrix3n7vr6y-source.drv
  /nix/store/8x0qw78aqx38vgk4kw6vpr7likf0vmh6-dvc-3.5.0.drv
building '/nix/store/b47hm2bp5zzxjm3ggjmyphrix3n7vr6y-source.drv'...

trying https://github.com/iterative/dvc/archive/refs/tags/3.5.0.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
100  523k    0  523k    0     0   539k      0 --:--:-- --:--:-- --:--:--  539k
unpacking source archive /build/3.5.0.tar.gz
error: hash mismatch in fixed-output derivation '/nix/store/b47hm2bp5zzxjm3ggjmyphrix3n7vr6y-source.drv':
         specified: sha256-AQE8KQ5j/EgN1P2HFghWXgQJbBc+KYu8kwNeV0Tktho=
            got:    sha256-AiQT6ZD0OmI+VM6DWA+WhbcxXU6+c5vS+dMXQicaM/U=
error: 1 dependencies of derivation '/nix/store/8x0qw78aqx38vgk4kw6vpr7likf0vmh6-dvc-3.5.0.drv' failed to build

```
### Additional context

Add any other context about the problem here.

### Notify maintainers
@fabaff

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/kvk1f2dmckch7y5hgf4ag2zpmdc528cz-nix-info
copying path '/nix/store/kvk1f2dmckch7y5hgf4ag2zpmdc528cz-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.38-2-lts, EndeavourOS, noversion, 2023.05.28`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.16.1`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/244148
