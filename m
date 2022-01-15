From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mongodb attribute should refer to a newer version
Date: Sat, 15 Jan 2022 15:23:05 +0000
Message-ID: <155121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155121
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`mongodb` can no longer be built as it depends on old `python2` packages through and older Python 2 version of scons. Using a newer scons version is not possible.

### Steps To Reproduce
```
nix-build -A mongodb
```
### Notify maintainers
@bluescreen303 @offlinehacker @cstrahan @bryanasdev000 @andir @pjjw @dotlambda

https://github.com/NixOS/nixpkgs/pull/155025#issuecomment-1013698965

---
GitHub: https://github.com/NixOS/nixpkgs/issues/155121
