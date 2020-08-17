From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos-option: use the system's nix package
Date: Mon, 17 Aug 2020 11:33:08 +0000
Message-ID: <95682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95682
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This guarantees that 'nixos-option' accepts the same nix expressions as 'nix', 'nixos-rebuild' and 'nixos-install'.

In my specific case I was using a modified version of nix for `nix.package`, which lead to a system where nixos-option couldn't parse my nixos configuration.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/95682
base-commit: 4e2b0fe83375b452355610e7d16c9fc93ce4cb06
