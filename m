From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: texlab references rustc
Date: Sun, 16 Aug 2020 09:22:24 +0000
Message-ID: <95568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95568
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**To Reproduce**

```
$ nix why-depends -f. texlab rustc
/nix/store/2wzyn5db2k9l97hhjifxwdxyk3srsl47-texlab-2.2.0
╚═══lib/libhtml2md.so: …IBC_2.2.5.GLIBC_2.14./nix/store/1r7l5brzhjjm1lnx04f4gszy1xgjm1gi-rustc-1.45.0/lib/rustlib/x86_64…
    => /nix/store/1r7l5brzhjjm1lnx04f4gszy1xgjm1gi-rustc-1.45.0
```

**Expected behavior**
No rustc reference

**Notify maintainers**

@MetaDark & myself.

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: texlab
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/95568
