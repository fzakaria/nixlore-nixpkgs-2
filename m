From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Path library functions
Date: Thu, 12 Jan 2023 21:09:35 +0000
Message-ID: <210426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/210426
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For something like [source combinators](https://github.com/NixOS/nixpkgs/pull/112083) we should have a solid foundation for functions interacting with path values. This issue tracks progress on such a path library.

Originally such a path library was proposed in https://github.com/NixOS/nixpkgs/pull/200718, but has been redesigned after feedback from @roberth, @fricklerhandwerk and taking (reasonable) [lazy tree](https://github.com/NixOS/nix/pull/6530)-compatibility into account.

- [x] General design, subpath validation and normalisation: https://github.com/NixOS/nixpkgs/pull/205190
- [x] Appending subpaths: https://github.com/NixOS/nixpkgs/pull/208887
- [x] Joining subpaths together: https://github.com/NixOS/nixpkgs/pull/209099
- [x] Deprecating confusing string functions with paths: https://github.com/NixOS/nixpkgs/pull/221204
- [x] Path ordering: https://github.com/NixOS/nixpkgs/pull/237610
- [x] Prefix stripping: https://github.com/NixOS/nixpkgs/pull/238013
- [x] Path component common prefix: https://github.com/NixOS/nixpkgs/pull/243520
- [x] Path parts splitting: https://github.com/NixOS/nixpkgs/pull/244358
- [x] Subpath component splitting: https://github.com/NixOS/nixpkgs/pull/242695
- [x] Path component list prefix checking and removal: https://github.com/NixOS/nixpkgs/pull/243511
- [ ] ~~Path difference and common ancestor: https://github.com/NixOS/nixpkgs/pull/209375~~
- [ ] ~~Path ordering and prefix stripping: https://github.com/NixOS/nixpkgs/pull/210423~~
- [ ] ~~Subpath-based source filtering: https://github.com/NixOS/nixpkgs/pull/221361~~

There's also more functions we could add:
- Re-exporting safer versions of `dirOf` and `baseNameOf` from `lib.path`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/210426
