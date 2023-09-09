From: "karmanyaahm" <karmanyaahm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Ipopt does not set pkgConfigModules
Date: Sat, 09 Sep 2023 23:15:44 +0000
Message-ID: <254307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/254307
X-GitHub-Login: karmanyaahm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Ipopt doesn't show up in PKG_CONFIG_PATH, so my library that needs it (casadi) cannot find it unless I manually set
```
export PKG_CONFIG_PATH=$PKG_CONFIG_PATH:${ipopt}/lib/pkgconfig
```

### Expected behavior
Ipopt provides meta.pkgConfigModules like other C++ libraries.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/254307
