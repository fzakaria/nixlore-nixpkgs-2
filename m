From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot build interactive test driver anymore
Date: Mon, 15 Nov 2021 18:31:55 +0000
Message-ID: <146169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146169
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When building an interactive test driver with `driverInteractive` and running the generated binary, the test just runs without an interactivity.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix-build nixos/tests/abc.nix -A driverInteractive`
2. `result/bin/nixos-test-driver`
3. Observe that the test just starts instead of displaying the interactive prompt.

### Expected behavior

I'd expect to be dropped into the interactive prompt.

### Notify maintainers
cc @roberth as someone who's touched `testing-python.nix` a lot.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/146169
