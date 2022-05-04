From: "zaphar" <zaphar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Fix sile for darwin platforms now that there is a makeBinaryWrapper solution
Date: Wed, 04 May 2022 01:46:01 +0000
Message-ID: <171473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171473
X-GitHub-Login: zaphar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The sile is currently broken on darwin platforms due to issue #23018. The solution for that is now fixed however. It would be nice if we could get sile deployable on darwin again using that solution.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Use a darwin based platform (MacOS)
2. run `nix-shell -p sile`
3. See an error that sile is broken on the darwin platform

### Expected behavior
I should get a shell with `sile` available

### Notify maintainers
@doronbehar @alerque

---
GitHub: https://github.com/NixOS/nixpkgs/issues/171473
