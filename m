From: "j4m3s-s" <j4m3s-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Firefox segfault when the hardened profile activated
Date: Fri, 18 Sep 2020 20:29:37 +0000
Message-ID: <98235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98235
X-GitHub-Login: j4m3s-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Firefox segfault on launch when using the hardened profile. 

**To Reproduce**
Steps to reproduce the behavior:
1. Install firefox
2. Activate the hardened profile
3. launch firefox

**Notify maintainers**
@taku0 

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.59, NixOS, 20.09pre-git (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.7`
 - channels(root): `"nixos, nixos-hardware"`
 - channels(j4m3s): `"home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixos modules affected by the problem
module:
  firefox-bin
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/98235
