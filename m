From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] glibc: allow overriding common.nix
Date: Thu, 12 Jan 2023 08:27:43 +0000
Message-ID: <210325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210325
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

This PR allows `glibc/default.nix` to append to or modify -- rather than only replace -- attributes defined in `glibc/common.nix`

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [  aarch64-linux
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/210325
base-commit: 9b896acabe4332fee1939c33a310e17ee62e81bb
