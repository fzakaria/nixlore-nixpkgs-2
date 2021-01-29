From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] [20.09] firefox: 84.0.2 -> 85.0; firefox-esr: 78.6.1esr -> 78.7.0esr
Date: Fri, 29 Jan 2021 17:32:57 +0000
Message-ID: <111180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111180
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

https://www.mozilla.org/en-US/firefox/85.0/releasenotes/

Backport #110984 

###### Things done

- [x] Ran the nixos test for stable and esr
- [x] Tested on x86_64-linux Wayland with Pipewire
- [x] Tested on x86_64-linux X11
- [ ] Tested on aarch64

cc @ajs124 @taku0 @vcunat @lovesegfault

---
GitHub: https://github.com/NixOS/nixpkgs/pull/111180
base-commit: 22a2b332378b99461edeaf9754dc2d6b4a210148
