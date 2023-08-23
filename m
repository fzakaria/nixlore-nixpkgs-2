From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Investigate returning __splicedPackages when importing nixpkgs
Date: Wed, 23 Aug 2023 16:37:56 +0000
Message-ID: <251005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/251005
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The NixOS module for Nixpkgs does this since https://github.com/NixOS/nixpkgs/pull/190358. Should all callers of Nixpkgs do so? If so, make Nixpkgs always return `__splicedPackages`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/251005
