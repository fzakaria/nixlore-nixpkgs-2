From: "tbenst" <tbenst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [20.09] Middle click broken
Date: Wed, 30 Sep 2020 05:37:58 +0000
Message-ID: <99143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99143
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
After upgrading from 20.03 to 20.09, middle click is no longer working for me using KDE.

**To Reproduce**
`xev` does capture an event during a middle click
```
PropertyNotify event, serial 39, synthetic NO, window 0x7200001,
    atom 0x1c5 (_NET_WM_ICON_GEOMETRY), time 111099694, state PropertyNew96,1648),
    state 0x0, keycode 36 (keysym 0xff0d, Return), same_screen YES,
"   XLookupString gives 1 bytes: (0d) "
    XFilterEvent returns: False
```

But middle clicking links in firefox, yanking text, etc are not functional.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/99143
