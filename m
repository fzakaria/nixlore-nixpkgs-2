From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] systemd: Build tests in Linux VM
Date: Sun, 07 May 2023 00:25:24 +0000
Message-ID: <230425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230425
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds a package that is functionally equivalent to the `systemd` package, except that it's built in a Linux VM so that its tests can run. Surprisingly, out of the box, all but a few of these tests pass. This is a draft PR because the derivation obviously doesn't build yet. But it'd be nice to have an indicator in Hydra of whether or not systemd's tests are passing.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/230425
base-commit: 590d05ac6cef6ff3fc471095490d6e26631b4813
