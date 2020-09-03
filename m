From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Calibre doesn't build anymore
Date: Thu, 03 Sep 2020 15:08:30 +0000
Message-ID: <97025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97025
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Calibre requires on Python2 and dnspython. nixpkgs recently updated dnspython to version 2 (a7b5b18ab92f4f4b303d3d3526b91a28f627c68c) which requires Python3 (fe23db1fdd2d1edfdf009404bac01cd7d3e84706).

This is similar to https://github.com/NixOS/nixpkgs/pull/96625.

**To Reproduce**

```
nix-build -A calibre
```

**Notify maintainers**

/cc @domenkozar @pSub @AndersonTorres 

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.0-10-amd64, Debian GNU/Linux, 10 (buster)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.7`
 - channels(root): `"nixpkgs-20.09pre240426.f9567594d5a"`
 - channels(cassou): `"home-manager, nixpkgs-20.09pre240426.f9567594d5a"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/97025
