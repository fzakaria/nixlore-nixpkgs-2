From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dmd fails to build:
Date: Sat, 18 Sep 2021 08:15:59 +0000
Message-ID: <138376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138376
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`dmd` fails the build as: https://hydra.nixos.org/build/153068055

```
searching for dependencies of /nix/store/rciyy42cshid702l6bryljd4aac14drn-dmd-bootstrap-2.090.1/lib32/libphobos2.so.0.90.1
  ld-linux.so.2 -> not found!
autoPatchelfHook could not satisfy dependency ld-linux.so.2 wanted by /nix/store/rciyy42cshid702l6bryljd4aac14drn-dmd-bootstrap-2.090.1/lib32/libphobos2.so.0.90.1
Add the missing dependencies to the build inputs or set autoPatchelfIgnoreMissingDeps=true
```

### Notify maintainers

@ThomasMader @lionello 

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: dmd
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/138376
