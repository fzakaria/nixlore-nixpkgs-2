From: "lunik1" <lunik1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: mpvScripts.uosc
Date: Mon, 27 Feb 2023 17:39:20 +0000
Message-ID: <218653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/218653
X-GitHub-Login: lunik1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

Feature-rich minimalist proximity-based UI for [MPV player](https://mpv.io/).

I have tried to package this myself, but unlike most other mpvScripts packaged on nixpkgs so far, uosc uses multiple lua files. A [naïve attempt at packaging](https://github.com/lunik1/nur-packages/blob/dfb797e9f299838231e20cb8ecc8eaaa11ee856e/pkgs/mpv-scripts/uosc/default.nix) gives this error from mpv:

```
[uosc] Lua error: ...8shrgl2sr3bnl3k7g0-uosc-4.5.0/share/mpv/scripts/uosc.lua:15: module 'uosc_shared/lib/std' not found:
[uosc] 	no field package.preload['uosc_shared/lib/std']
[uosc] 	no file '/nix/store/pdrw76vs6ns8ss4jjla0kfybnkxpzjgm-lua-5.2.4-env/share/lua/5.2/uosc_shared/lib/std.lua'
[uosc] 	no file '/home/corin/.config/mpv/scripts/uosc_shared/lib/std.lua'
[uosc] 	no file '/nix/store/pdrw76vs6ns8ss4jjla0kfybnkxpzjgm-lua-5.2.4-env/lib/lua/5.2/uosc_shared/lib/std.so'
```

I would appreciate if anyone has any ideas on how the existing mpvScripts management in NixOS can be used to package this, or if a bigger overhaul would be needed.

[See related discouse thread.](https://discourse.nixos.org/t/packaging-multi-file-mpv-scripts-uosc/24601)

**Metadata**

* homepage URL: https://github.com/tomasklaen/uosc
* source URL: https://github.com/tomasklaen/uosc
* license: gpl3
* platforms: linux, darwin

---
GitHub: https://github.com/NixOS/nixpkgs/issues/218653
