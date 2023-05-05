From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] oculante: (really) fix wayland
Date: Fri, 05 May 2023 04:47:15 +0000
Message-ID: <230034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230034
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

This commit cherry-picks a patch which is merged upstream but unreleased.  The patch reverts obnoxious behavior in all previous versions of oculante which would force X11 *even when $DISPLAY is unset*.

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [x] aarch64-linux
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/230034
base-commit: fed0618057e5714b2eb0b88bedbe671ce057a41a
