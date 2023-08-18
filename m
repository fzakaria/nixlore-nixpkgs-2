From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: blender: no path-guided lighting support
Date: Fri, 18 Aug 2023 08:27:41 +0000
Message-ID: <249910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249910
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

blender supports [path guiding](https://wiki.blender.org/wiki/Reference/Release_Notes/3.4/Cycles#Path_Guiding) for better lighting results since 3.4. the nixos package does not support this, presumably due to missing dependencies (at least that's what the hydra logs make it look like)

### Notify maintainers

@veprbl @cillianderoiste 

### Metadata
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.41, NixOS, 23.11 (Tapir), 23.11.20230807.b367b9c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.15.1`
 - nixpkgs: `/nix/store/ikmjxacwnd92gy39mrg8gm4fgn2di4kl-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/249910
