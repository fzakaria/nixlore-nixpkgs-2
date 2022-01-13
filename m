From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: variety doesn't work after bash update
Date: Thu, 13 Jan 2022 06:31:26 +0000
Message-ID: <154840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154840
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Recently variety stops working on NixOS. Pictures are downloaded well but the wallpaper can't be changed and can only be set in system setting. That's because of the hardcoded shebang which is taken from `${stdenv.shell}` on the first installation. So when the bash is updated the script can't find it. It should be set as something like `#!/usr/bin/env bash`. Not sure if this is a nixos bug.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install variety
2. Update bash

### Expected behavior
It works after the bash update.

### Notify maintainers

@p3psi-boo @AndersonTorres @zfnmxt

---
GitHub: https://github.com/NixOS/nixpkgs/issues/154840
