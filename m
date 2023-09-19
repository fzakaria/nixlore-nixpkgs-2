From: "jzbor" <jzbor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: uutils-coreutils-noprefix
Date: Tue, 19 Sep 2023 17:16:11 +0000
Message-ID: <256149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/256149
X-GitHub-Login: jzbor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

The alternative coreutils package from uutils is already packaged, although with a prefix infront of the binaries. It is possible to override the `prefix` argument, however this results in long build times as it is not covered by hydra builds. It would be nice to have a package available without the prefix, as a replacement for GNU's coreutils. I know it is not ready to be used on a system level as it is not 1:1 compatible with GNU (yet), however I have been using it just fine for the last couple of months in my user session (with home-manager).

@siraben @SuperSandro2000 

**Metadata**

* homepage URL: https://github.com/uutils/coreutils
* source URL: https://github.com/uutils/coreutils
* license: mit
* platforms:  linux, darwin

---
GitHub: https://github.com/NixOS/nixpkgs/issues/256149
