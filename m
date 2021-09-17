From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] emacs.pkgs.*: fix to unblock channel
Date: Fri, 17 Sep 2021 13:26:13 +0000
Message-ID: <138279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138279
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Unblock nixos-unstable-small by fixing tarball job.

###### Things done
`nix-build nixos/release-small.nix -A nixpkgs.tarball`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/138279
base-commit: f8420fd6df9b70b10b88a66d4bfd085863e2f9d4
