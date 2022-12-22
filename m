From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: VSCodium wayland integration test fails on aarch64-linux
Date: Thu, 22 Dec 2022 11:53:20 +0000
Message-ID: <207234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207234
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The integration test for vscodium repeatedly failed when run by ofborg:
https://github.com/NixOS/nixpkgs/runs/9543439765
https://github.com/NixOS/nixpkgs/pull/205034/checks?check_run_id=9953603406

In particular, it seems to be the wayland subtest that fails.

### Notify maintainers

CC @Synthetica9

---
GitHub: https://github.com/NixOS/nixpkgs/issues/207234
