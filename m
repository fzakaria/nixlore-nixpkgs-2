From: "jpotier" <jpotier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: VCV Rack doesn't build anymore (again)
Date: Fri, 25 Dec 2020 15:35:22 +0000
Message-ID: <107580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107580
X-GitHub-Login: jpotier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
VCV Rack doesn't build anymore (again), and I'm a bit puzzled as to what is going on.

**To Reproduce**
Steps to reproduce the behavior:
1. checkout latest nixpkgs at 57a787c9fa91f149c86a1ce83d57e07cfa589e07 (nixos-unstable)
2. `nix repl -I nixpkgs=. '<nixpkgs>'`
3. `:b vcv-rack`

**Expected behavior**
I'm expecting this build to finish successfully.

**Screenshots**
``` 
nix-repl> :b vcv-rack
builder for '/nix/store/s0r877vpr7njb272r98pxh9rk68d1xd6-source.drv' failed with exit code 1; last 7 log lines:

  trying https://bitbucket.org/jpommier/pffft/get/74d7261be17cf659d5930d4830609406bd7553e3.tar.gz
    % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                   Dload  Upload   Total   Spent    Left  Speed
  100 46632  100 46632    0     0  22069      0  0:00:02  0:00:02 --:--:-- 22069
  unpacking source archive /build/74d7261be17cf659d5930d4830609406bd7553e3.tar.gz
  chmod: cannot access '/nix/store/hl46wx53m1xwka5xpq1sa1gaz0h83r5g-source': No such file or directory
cannot build derivation '/nix/store/91qa95x3ala0rkbv90jlvl3847174qnb-VCV-Rack-1.1.6.drv': 1 dependencies couldn't be built
[1 built (1 failed)]
error: build of '/nix/store/91qa95x3ala0rkbv90jlvl3847174qnb-VCV-Rack-1.1.6.drv' failed
```
**Additional context**
Add any other context about the problem here.

**Notify maintainers**
@Moredread
@nathyong

**Metadata**

 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.2, NixOS, 21.03pre-git (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(root): `"nixos-21.03pre259605.57a787c9fa9, overlay-personal"`
 - nixpkgs: `/nix/store/8vl2ysr33rfsvrxdgd1i43rmr6sh06wi-nixpkgs-src`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: vcv-rack
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/107580
