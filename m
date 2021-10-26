From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "calibre: 5.29.0 -> 5.30.0"
Date: Tue, 26 Oct 2021 03:11:18 +0000
Message-ID: <142914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142914
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#142902

```
error: hash mismatch in fixed-output derivation '/nix/store/jpar1pri8gnig1lvm6qkyfzifz6ay6bn-calibre-5.30.0.tar.xz.drv':
         specified: sha256-9ymHEpTHDUM3NAGoeSETzKRLKgJLRY4eEli6N5lbZug=
            got:    sha256-jvh/JLpMpW2EIlKVFpDJZAL072CWthh0JPQOBjvGDRU=
```

PR didn't update the source hash.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/142914
base-commit: 30f73c6493b4877753da54bfafd1aef90f0eebdf
