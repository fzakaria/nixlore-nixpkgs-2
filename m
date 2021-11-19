From: "yihuang" <yihuang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vimHugeX on macos can't access system clipboard
Date: Fri, 19 Nov 2021 07:02:49 +0000
Message-ID: <146586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146586
X-GitHub-Login: yihuang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
vimHugeX on macos can't access system clipboard

### Steps To Reproduce

1. Install
```
$ nix-channel --list
nixpkgs https://nixos.org/channels/nixpkgs-unstable
$ nix-env -iA nixpkgs.vimHugeX
```
2. In vim, `"*y`, `"*p` don't work

---
GitHub: https://github.com/NixOS/nixpkgs/issues/146586
