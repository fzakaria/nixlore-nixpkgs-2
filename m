From: "astrojhgu" <astrojhgu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: The sha256 key of a file of write_stylus seems to be wrong or out-of-dated
Date: Sat, 22 Aug 2020 06:19:19 +0000
Message-ID: <95963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95963
X-GitHub-Login: astrojhgu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When I trying to install write_styus, the `nixos-rebuild` complained
```
trying https://www.iconfinder.com/icons/50835/download/png/256
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed

trying http://www.styluslabs.com/write/write209.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 19157  100 19157    0     0   9245      0  0:00:02  0:00:02 --:--:--  9250
hash mismatch in fixed-output derivation '/nix/store/vx10ab0bi88ryql8fvxycjr54zcwxg1x-256':
  wanted: sha256:0abdya42yf9alxbsmc2nf8jwld50zfria6z3d4ncvp1zw2a9jhb8
  got:    sha256:19r5vdxfrnw6alnvcdmyhxz0gcw5577j20592gnhnjmjin3kg7qv
cannot build derivation '/nix/store/qsiwdnmkc7yfy3ih0iyzrz1ngs28vifz-Write.desktop.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/abkir6xyk4yrwgsb4ngibqv4d3rma8h5-write_stylus-209.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/f9ajas7hzb37zhfzr4fdzalm2gq89y7x-system-path.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/g9ajhbf3z4fzcczg2lrwn25lcd7i77a9-nixos-system-perseus-20.03.2819.f0924dbf552.drv': 1 dependencies couldn't be built
error: build of '/nix/store/g9ajhbf3z4fzcczg2lrwn25lcd7i77a9-nixos-system-perseus-20.03.2819.f0924dbf552.drv' failed
```
**To Reproduce**
Steps to reproduce the behavior:
1. add write_stylus into configure.nix
2. run `sudo nixos-rebuild boot`
3. the error will appear

**Expected behavior**
A clear and concise description of what you expected to happen.
Normally install the package

**Screenshots**
If applicable, add screenshots to help explain your problem.

**Additional context**
Add any other context about the problem here.

**Notify maintainers**

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.7.15, NixOS, 20.03.2819.f0924dbf552 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.6`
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
GitHub: https://github.com/NixOS/nixpkgs/issues/95963
