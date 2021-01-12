From: "GovanifY" <GovanifY@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: notmuch broken on latest unstable
Date: Tue, 12 Jan 2021 09:01:24 +0000
Message-ID: <109092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109092
X-GitHub-Login: GovanifY
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
notmuch fails to build in the unstable branch, its test suite fails and reports an error

**To Reproduce**
`nixos-rebuild` with notmuch somewhere in your environment
**Additional context**
```
Notmuch test suite complete.
1207/1224 tests passed.
3 broken tests failed as expected.
14 tests failed.
All tests in 1 file skipped.
make: *** [test/Makefile.local:75: test] Error 1
builder for '/nix/store/lqv0vpl61i0ccbwgqi4z4y7pnm9iaxbm-notmuch-0.31.drv' failed with exit code 2
cannot build derivation '/nix/store/farp52vkpmnsjfhinrp84xzcdkkjv70s-man-paths.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/mlcsajhrc109hgxll520bdskw0z5mnvw-neomutt-20201127.drv': 1 dependencies couldn't be built
```

**Notify maintainers**
@flokli @puckipedia 

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.9.16-hardened, NixOS, 21.03pre260787.56bb1b0f7a3 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(root): `"nixos-21.03pre262347.257cbbcd3ab, nixos-hardware"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: notmuch
# a list of nixos modules affected by the problem
module: 
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/109092
