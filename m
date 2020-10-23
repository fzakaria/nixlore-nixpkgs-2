From: "remimimimimi" <remimimimimi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: riscv-pk build error
Date: Fri, 23 Oct 2020 19:14:28 +0000
Message-ID: <101492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101492
X-GitHub-Login: remimimimimi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I have riscv64 compatible gcc compiler but build file use standard x86 version

**To Reproduce**
Steps to reproduce the behavior:
1. ```nix-env -iA nixos.riscv-pk```

**Expected behavior**
Normal installation

**Screenshots**
![image](https://user-images.githubusercontent.com/33205215/97044151-515b5480-157c-11eb-8ffd-6a0a66112fcc.png)

**Notify maintainers**
@shlevy 

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.72, NixOS, 20.03.3158.7c2a362b58a (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.6`
 - channels(remi): `"home-manager-20.03"`
 - channels(root): `"nixos-20.03.3158.7c2a362b58a, nixos-unstable-21.03pre248170.007126eef72"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixos modules affected by the problem
module:
    spike
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/101492
