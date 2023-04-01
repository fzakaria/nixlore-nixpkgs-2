From: "MangoIV" <MangoIV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `dontCheck` for haskell packages doesn't remove dependencies
Date: Sat, 01 Apr 2023 11:19:39 +0000
Message-ID: <224197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224197
X-GitHub-Login: MangoIV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

using `dontCheck` doesn't remove the need for dependencies 

### Steps To Reproduce
Steps to reproduce the behavior:

`nix build github:jfaure/irie-lang/4aac3edc221e8309396c8a547adfab20f3e961f7`

### Expected behavior
`dontCheck` removes the need for depending on `fused-effects` as it is only a dependency for the testsuite https://github.com/jfaure/Irie-lang/blob/4aac3edc221e8309396c8a547adfab20f3e961f7/flake.nix#L27

### Additional context

- `callHackage` is used

---
GitHub: https://github.com/NixOS/nixpkgs/issues/224197
