From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unicode character insertion broken with ibus input method
Date: Sun, 16 Apr 2023 20:10:42 +0000
Message-ID: <226526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226526
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Unicode codepoint insertion stopped working sometimes around GNOME 44 update.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Press `Ctrl`-`Shift`-`u`
2. Type an unicode codepoint number (e.g. `2019`) into the prompt.
3. Press `Enter` key
4. The prompt disappears without anything being inserted.

### Expected behavior
Single quote/apostrophe should be inserted.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
It happens on both XOrg and Wayland GNOME sessions, in various apps: GTK 4 (GNOME Text Editor), Qt (Telegram Desktop) and Firefox.
It does not happen when I remove `i18n.inputMethod.enabled = "ibus";` from the test VM configuration.

### Notify maintainers

@NixOS/freedesktop
@NixOS/gnome

### Metadata

Using fresh NixOS VM on latest nixos-unstable 85b081528b937df4bfcaee80c3541b58f397df8b

---
GitHub: https://github.com/NixOS/nixpkgs/issues/226526
