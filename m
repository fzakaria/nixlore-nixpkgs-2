From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tests.trivial is always a changed path
Date: Tue, 18 May 2021 19:33:21 +0000
Message-ID: <123572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123572
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is an issue in the test added by #123111. This line
https://github.com/NixOS/nixpkgs/blob/cc60f81e69154789ad3e23f0ec60110ed3f7aece/pkgs/build-support/trivial-builders/test.nix#L16
introduces a dependency on the contents of nixpkgs, making every change evaluate with a different hash.

cc @roberth @Profpatsch

---
GitHub: https://github.com/NixOS/nixpkgs/issues/123572
