From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [20.09] OVA deliverable fails to produce from failed virtualbox build
Date: Sun, 27 Sep 2020 15:04:31 +0000
Message-ID: <98949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98949
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
20.09 is blocked by the OVA test https://hydra.nixos.org/job/nixos/release-20.09/tested
https://hydra.nixos.org/build/127947924

This is the broken virtualbox build: https://hydra.nixos.org/build/127906211
Build log: https://hydra.nixos.org/build/127906211/nixlog/2

OVA release.nix: https://github.com/NixOS/nixpkgs/blob/master/nixos/release.nix#L195
```
nix-build nixos/release.nix -A ova.x86_64-linux
``` 
**Additional context**
> OVA =  Bootable VirtualBox virtual appliance as an OVA file (i.e. packaged OVF).

https://github.com/NixOS/nixpkgs/pull/97411 was merged recently. Any ideas @Ma27?

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: virtualbox nixos.ova
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/98949
