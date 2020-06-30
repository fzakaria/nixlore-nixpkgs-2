From: "phdoerfler" <phdoerfler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos.yed is broken
Date: Tue, 30 Jun 2020 09:10:09 +0000
Message-ID: <91817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91817
X-GitHub-Login: phdoerfler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

```
$ nix-env -iA nixos.yed
installing 'yEd-3.19.1.1'
these derivations will be built:
  /nix/store/pk3vz81zbvdbiambynhqh3nsr5ds8g3f-source.drv
  /nix/store/2s701i45bi47kynh6mhw1h8l0vfjha6p-yEd-3.19.1.1.drv
building '/nix/store/pk3vz81zbvdbiambynhqh3nsr5ds8g3f-source.drv'...

trying https://www.yworks.com/resources/yed/demo/yEd-3.19.1.1.zip
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   219  100   219    0     0   1216      0 --:--:-- --:--:-- --:--:--  1216
100 29259  100 29259    0     0   114k      0 --:--:-- --:--:-- --:--:--  114k
unpacking source archive /build/yEd-3.19.1.1.zip
[/build/yEd-3.19.1.1.zip]
  End-of-central-directory signature not found.  Either this file is not
  a zipfile, or it constitutes one disk of a multi-part archive.  In the
  latter case the central directory and zipfile comment will be found on
  the last disk(s) of this archive.
unzip:  cannot find zipfile directory in one of /build/yEd-3.19.1.1.zip or
        /build/yEd-3.19.1.1.zip.zip, and cannot find /build/yEd-3.19.1.1.zip.ZIP, period.
do not know how to unpack source archive /build/yEd-3.19.1.1.zip
builder for '/nix/store/pk3vz81zbvdbiambynhqh3nsr5ds8g3f-source.drv' failed with exit code 1
cannot build derivation '/nix/store/2s701i45bi47kynh6mhw1h8l0vfjha6p-yEd-3.19.1.1.drv': 1 dependencies couldn't be built
error: build of '/nix/store/2s701i45bi47kynh6mhw1h8l0vfjha6p-yEd-3.19.1.1.drv' failed
```

**Metadata**

 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.49, NixOS, 20.09.git.f1d45b6be7b (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.6`
 - channels(philipp): `""`
 - channels(root): `"nixos-20.03.2351.f8248ab6d9e"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/91817
