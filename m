From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: helvum: build broken on unstable
Date: Sun, 25 Jul 2021 17:21:12 +0000
Message-ID: <131498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/131498
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Helvum build is broken on unstable

### Steps To Reproduce
Steps to reproduce the behavior:
1. Checkout master
2. Build helvum

### Expected behavior
Build suceeds.

### Screenshots
https://hydra.nixos.org/build/148449711/nixlog/1

### Additional context
Since it's pipewire-sys crate that fails, I suspect it was a pipewire upgrade that broke it

### Notify maintainers
@fufexan 

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/131498
