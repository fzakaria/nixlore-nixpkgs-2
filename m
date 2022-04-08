From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: openmoji has started taking forever to build.
Date: Fri, 08 Apr 2022 13:05:00 +0000
Message-ID: <167869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167869
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

openmoji-color and openmoji-black now both take >12h to build. They are timing out on hydra https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.openmoji-color.x86_64-linux.

### Steps To Reproduce
Steps to reproduce the behavior:
1. nix-build -A openmoji-color

### Notify maintainers
@fgaz

---
GitHub: https://github.com/NixOS/nixpkgs/issues/167869
