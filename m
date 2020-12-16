From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] wireshark: Do $PATH lookup in wireshark.desktop instead of hardcoding derivation
Date: Wed, 16 Dec 2020 02:53:36 +0000
Message-ID: <106996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106996
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm forwarding this patch that I received via email:
```
commit 251349dac30e4de0d9d0c982ccbe4e12c3217ccb
Author: Klemens Nanni <klemens.nanni@siticom.de>
Date:   Wed Nov 18 23:30:58 2020 +0100

    wireshark: Do $PATH lookup in wireshark.desktop instead of hardcoding derivation

    See db236e588de "steam: Do $PATH lookup in steam.desktop [...]".
    tl;dr: Otherwise widget/panel/desktop icons in DEs like KDE break.

    As upstream's .desktop file does not contain any executable paths,
    simply avoid substitution.

    Message-Id: <97c3e797-d844-4d0a-9ccf-397745f83aeb@siticom.de>
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/106996
base-commit: 5d5e970ce04933576957dfbf99cb7d4c1802c60d
