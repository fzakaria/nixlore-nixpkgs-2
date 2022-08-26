From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] release-cross.nix: skip job which requires build.canExec host
Date: Fri, 26 Aug 2022 00:54:55 +0000
Message-ID: <188339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188339
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

This fixes the Hydra build failure that @vcunat noticed [here](https://github.com/NixOS/nixpkgs/pull/185284#issuecomment-1227059557).

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/188339
base-commit: f6c433d5a61bb05c675562a1988d0a8177f3f9a1
