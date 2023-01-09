From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `tests.cross.llvm.file` fails at eval with Unknown CPU type: mipsisa32r6
Date: Mon, 09 Jan 2023 21:55:35 +0000
Message-ID: <209952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/209952
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the other `tests.cross` fail too

```
$ nix build ".#tests.cross.llvm.file"
error: Unknown CPU type: mipsisa32r6
```

would you happen to know anything about this? @amjoseph-nixpkgs 

https://github.com/NixOS/nixpkgs/blob/35f1f865c03671a4f75a6996000f03ac3dc3e472/pkgs/test/cross/default.nix#L5-L8

---
GitHub: https://github.com/NixOS/nixpkgs/issues/209952
