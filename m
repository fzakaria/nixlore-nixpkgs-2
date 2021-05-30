From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos testing framework doesn't produce log.html anymore
Date: Sun, 30 May 2021 18:43:11 +0000
Message-ID: <124988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124988
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
nixos testing framework doesn't produce log.html anymore

**To Reproduce**
1. `nix-build ./nixos/tests/login.nix` (on release-21.05 branch).
2. The `./result` is missing the log.html file.

**Expected behavior**
Last time I ran NixOS tests (probably years ago!) there was a log.html file in the output, and the nixos manual also documents the existence of log.html: https://nixos.org/manual/nixos/stable/#sec-running-nixos-tests.

**Notify maintainers**

---
GitHub: https://github.com/NixOS/nixpkgs/issues/124988
