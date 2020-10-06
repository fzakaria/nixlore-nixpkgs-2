From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [20.09] nixos/installer: drop the extra nixUnstable in nixos-install
Date: Tue, 06 Oct 2020 20:32:58 +0000
Message-ID: <99897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99897
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
(Backport of #99615, cc @worldofpeace )

The only nix version available in the installer should be the version
configure in the module system. If someone needs `nixUnstable` in their
`nixos-install` they should probably set the module option and not just
add it to the closure.

(cherry picked from commit 544059b01f30d7d00939b27b82bb5bd4a974d45a)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/99897
base-commit: 001334b47c6cdfc35e94805380484e75004cdbf5
