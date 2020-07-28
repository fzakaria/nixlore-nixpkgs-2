From: "heapslip" <heapslip@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Applications linked against fontconfig 2.12 do not see fonts on nixos-unstable
Date: Tue, 28 Jul 2020 11:47:57 +0000
Message-ID: <94073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94073
X-GitHub-Login: heapslip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
After upgrade, fontconfig fails and various programs stop working (fx kitty / alacritty).
It seems that there's a problem with the fonts.conf file.

**To Reproduce**
Steps to reproduce the behavior:
1. upgrade on nightly
2. try to open kitty / alacritty
3. ...

Alacritty error:
```
Fontconfig error: Cannot load config file from /etc/fonts/2.11/fonts.conf
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/94073
