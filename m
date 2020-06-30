From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: firestarter: hash mismatch
Date: Tue, 30 Jun 2020 17:17:27 +0000
Message-ID: <91866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91866
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

7110bf59e9fa7e867ded61a1199b475c8451b8ef

```
building '/nix/store/miamjhr86rsx5l494jmhskyakmm22i1l-source.drv'...

trying https://github.com/tud-zih-energy/FIRESTARTER/archive/v1.7.4.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   134  100   134    0     0    572      0 --:--:-- --:--:-- --:--:--   572
100 79570    0 79570    0     0   114k      0 --:--:-- --:--:-- --:--:--  857k
unpacking source archive /build/v1.7.4.tar.gz
hash mismatch in fixed-output derivation '/nix/store/ifh785pzf4zf9y7lhrnvm7kyj0drihw1-source':
  wanted: sha256:161mg0h1hvp6bxfjdhyfqrljvphys896mfd36254rbgzxm38ibi7
  got:    sha256:0zqfqb7hf48z39g1qhbl1iraf8rz4d629h1q6ikizckpzfq23kd0
cannot build derivation '/nix/store/y3bb96h3cx39pphm1q5l53gm9rsac3wq-firestarter-1.7.4.drv': 1 dependencies couldn't be built
error: build of '/nix/store/y3bb96h3cx39pphm1q5l53gm9rsac3wq-firestarter-1.7.4.drv' failed
```

I don't know if we should just update it or not.

**To Reproduce**
Steps to reproduce the behavior:
1. `nix-build -A firestarter` on master

**Expected behavior**

**Screenshots**

**Additional context**

**Notify maintainers**
@astro

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.47, NixOS, 20.09pre231796.22a81aa5fc1 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.6`
 - channels(bbigras): `"home-manager, unstable-20.09pre231796.22a81aa5fc1"`
 - channels(root): `"nixos-20.09pre231796.22a81aa5fc1, nixos-hardware"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/91866
