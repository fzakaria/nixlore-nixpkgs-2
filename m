From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: biber fails to build on aarch64
Date: Wed, 12 May 2021 12:39:33 +0000
Message-ID: <122714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122714
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
https://hydra.nixos.org/build/142042799/nixlog/2

**To Reproduce**
```
nix-build -A biber --argstr system aarch64-linux
```
(works if you have `boot.binfmt.emulatedSystems = [ "aarch64-linux" ]` in your `configuration.nix`)

**Notify maintainers**

@ttuegel

---
GitHub: https://github.com/NixOS/nixpkgs/issues/122714
