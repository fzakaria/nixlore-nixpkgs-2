From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Texinfo failing to download on staging
Date: Sat, 25 Sep 2021 20:00:18 +0000
Message-ID: <139470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139470
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since https://github.com/NixOS/nixpkgs/pull/138063:

https://hydra.nixos.org/build/153907889/nixlog/3

```
error: unable to download 'https://ftpmirror.gnu.org/texinfo/texinfo-6.8.tar.xz': Couldn't resolve host name (6)
builder for '/nix/store/8x8fismhjkqwcl5qc2rq2zpm70sm9vv7-texinfo-6.8.tar.xz.drv' failed with exit code 1
```

cc @trofi

---
GitHub: https://github.com/NixOS/nixpkgs/issues/139470
