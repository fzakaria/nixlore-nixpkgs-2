From: "cas1no" <cas1no@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lxqt keyboard layout issue
Date: Sun, 12 Dec 2021 08:58:07 +0000
Message-ID: <150390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/150390
X-GitHub-Login: cas1no
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When using lxqt, I cannot add keyboard layouts to `Keyboard and Mouse Settings`.

### Steps To Reproduce
1. Open `Keyboard and Mouse Settings`.
2. Press `Add` button, and you'll see an empty list.

### Expected behavior
After pressing `Add` button there should be a list of languages.

### Additional context
As I can see, this happens, because the path to the `xkeyboard-config` is hard-coded in the lxqt itself.
https://github.com/lxqt/lxqt-config/blob/d11e93cea008432161907c96b749e4a28b2f6e58/lxqt-config-input/keyboardlayoutconfig.h#L26

Probably, this file should be patched, then the issue will be resolved.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/150390
