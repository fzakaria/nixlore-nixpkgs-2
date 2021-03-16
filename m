From: "vobloeb" <vobloeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pkgs.self -> pkgs.self-lang
Date: Tue, 16 Mar 2021 12:46:28 +0000
Message-ID: <116516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116516
X-GitHub-Login: vobloeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`self` is so common local variable name in Nix, so I bet somewhere it refers to `pkgs.self` instead.
Let's see for the breakages ofborg will find.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/116516
base-commit: f0b078ef9ddd1bcb960c0e2131fcfa4a3e78f549
