From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: qtbase no longer builds on x86_64-darwin with zlib 1.2.12
Date: Thu, 07 Apr 2022 13:22:14 +0000
Message-ID: <167708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167708
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

After the `zlib` update, [qtbase fails to build](https://hydra.nixos.org/build/172211145) with an seemingly related build error on `x86_64-darwin`. This blocks the `nixpkgs-unstable` channel at the moment.
```
ERROR: Feature 'system-zlib' was enabled, but the pre-condition 'libs.zlib' failed.
```
Possibly related: #166933.

### Steps To Reproduce

`nix-build -A qt5.qtbase`

### Notify maintainers

cc @ttuegel @qknight @periklis @bkchr @NixOS/darwin-maintainers

---
GitHub: https://github.com/NixOS/nixpkgs/issues/167708
