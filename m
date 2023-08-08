From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lib.types.string: Deprecation error instead of warning
Date: Tue, 08 Aug 2023 02:22:42 +0000
Message-ID: <247848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247848
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

The type has given a warning on use since [4 years ago](../commit/03391cd336b128a1639c648baf0f6c1a1271e0d2), I think it's safe to move the deprecation to the next stage: An error instead of a warning.

Before:
```
trace: warning: The type `types.string' of option `foo.enable' defined in `<unknown-file>' is deprecated. See https://github.com/NixOS/nixpkgs/pull/66346 for better alternative types.
```
After:
```
error: The type `types.string` is deprecated. See https://github.com/NixOS/nixpkgs/pull/66346 for better alternative types.
```
## Things done
- [x] Tested it manually

---
GitHub: https://github.com/NixOS/nixpkgs/pull/247848
base-commit: 01ed9866d68c90e209254acfcd343c528cfc4a72
