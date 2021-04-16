From: "attila-lendvai" <attila-lendvai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] unstable-updater.nix now understands a branch argument
Date: Fri, 16 Apr 2021 12:26:22 +0000
Message-ID: <119610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119610
X-GitHub-Login: attila-lendvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

the c2ffi project uses custom branches, and i would like to use an updater script for it.

see: https://github.com/NixOS/nixpkgs/pull/119564

###### Status

This is pretty much untested, and requires someone who understand the updater machinery. I was hopelessly far from being able to test it.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/119610
base-commit: 5c770035c8fa1e84b1362dc2fe6da30be0eef363
