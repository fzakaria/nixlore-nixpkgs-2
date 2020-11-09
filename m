From: "kfiz" <kfiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: qt5.qtwebengine does not build on darwin
Date: Mon, 09 Nov 2020 19:49:49 +0000
Message-ID: <103230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103230
X-GitHub-Login: kfiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
qtwebengine fails just after successfully configuring with error message
```
Using Xcode version , but at least version 8.3.3 is required to build Qt WebEngine.
QtWebEngine will not be built.
```
**To Reproduce**
``nix-shell -p qt5.qtwebengine``

**Expected behavior**
should compile

**Notify maintainers**
@matthewbauer @veprbl 

**Metadata**
```
 - system: `"x86_64-darwin"`
 - host os: `Darwin 19.6.0, macOS 10.15.7`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3`
 - channels(louis): `"home-manager, nixpkgs-21.03pre250093.0da76dab4c2"`
 - nixpkgs: `/Users/louis/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/103230
