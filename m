From: "kfiz" <kfiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gst-plugins-bad-1.18.0 does not build on Darwin
Date: Tue, 17 Nov 2020 16:38:26 +0000
Message-ID: <104062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104062
X-GitHub-Login: kfiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Building gst-plugins-bad-1.18.0 errors out on Darwin with:
``Package ‘libmicrodns-0.2.0’ in .../libmicrodns/default.nix:26 is not supported on ‘x86_64-darwin’, refusing to evaluate.``

**To Reproduce**
On master:
``nix-shell -p gst_all_1.gst-plugins-bad``

**Expected behavior**
should compile

**Additional context**
Version bump from 1.16.2 -> 1.18.0 in 0672de5b894a15e97da9cf82bf3052bde7919691 includes new dependencies libmicrodns and libva that might be incompatible for macOS

**Notify maintainers**
@matthewbauer @nh2 @jtojnar

**Metadata**
```
 - system: `"x86_64-darwin"`
 - host os: `Darwin 20.1.0, macOS 10.16`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/104062
