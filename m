From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] spandsp: fix cross compilation
Date: Sun, 26 Feb 2023 17:30:01 +0000
Message-ID: <218477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218477
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

This commit adds `autoreconfHook` and cherry-picks a patch submitted upstream in order to fix cross compilation.

- https://github.com/freeswitch/spandsp/pull/47

###### Things done

- Built on platform(s)
  - [x] aarch64-linux (cross from `x86_64-linux`)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/218477
base-commit: d3e9cbd3c7434bb89921605fc227ce1a7cc03594
