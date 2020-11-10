From: "kfiz" <kfiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gst_all_1.gst-plugins-bad does not build on Darwin
Date: Tue, 10 Nov 2020 05:58:44 +0000
Message-ID: <103274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103274
X-GitHub-Login: kfiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Building gst_all_1.gst-plugins-bad errors out with:
```
Project name: gst-plugins-bad
Project version: 1.16.2
Using 'CC_FOR_BUILD' from environment with value: 'clang'

meson.build:1:0: ERROR: Compiler clang can not compile programs.
```

**To Reproduce**
nix-shell -p gst_all_1.gst-plugins-bad

**Expected behavior**
should compile

**Notify maintainers**
@matthewbauer 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/103274
