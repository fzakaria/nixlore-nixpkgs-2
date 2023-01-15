From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: qt5.qt3d: build failure on x86_64-linux as of `fc5eb7ea28b`
Date: Sun, 15 Jan 2023 01:46:43 +0000
Message-ID: <210801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/210801
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


### Build log
```
No rule to make target '/build/qt3d-c3c7e6e/src/3rdparty/assimp/src/code/Common/Assimp.cpp', needed by '.obj/Assimp.o'.  Stop.
```

### Additional context
First failure in https://hydra.nixos.org/build/204517155
Likely due to https://github.com/NixOS/nixpkgs/pull/209196

### Notify maintainers
@K900

---
GitHub: https://github.com/NixOS/nixpkgs/issues/210801
