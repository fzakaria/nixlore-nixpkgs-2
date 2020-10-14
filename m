From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: digikam is broken on release-20.09
Date: Wed, 14 Oct 2020 10:54:20 +0000
Message-ID: <98879.c708325580@nixpkgs.nixlore.dev>
In-Reply-To: <98879@nixpkgs.nixlore.dev>
References: <98879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98879#issuecomment-708325580
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running with `LD_DEBUG=files` shows:
```
     16107:     file=libxcb-util.so.1 [0];  needed by /nix/store/an86ki36qka3nza2ibrhrfbk3l1a0fip-xcb-util-image-0.4.0/lib/libxcb-image.so.0 [0]
     16107:     file=libxcb-util.so.1 [0];  generating link map
     16107:       dynamic: 0x00007fc37dd12dd0  base: 0x00007fc37dd0c000   size: 0x0000000000007108
     16107:         entry: 0x00007fc37dd0f200  phdr: 0x00007fc37dd0c040  phnum:                  8
     16107:
     16107:     /nix/store/wmv4499lyqzywqxi59wrsr3zdn8qryk1-qtbase-5.12.7-bin/lib/qt-5.12.7/plugins/platforms/../../../../../w70ys9lv4j2h6f3di1jhqyxav8059ywv-qtbase-5.12.7/lib/libQt5XcbQpa.so.5: error: symbol lookup error: undefined symbol: _ZN22QWindowSystemInterface16handleCloseEventINS_15DefaultDeliveryEEEvP7QWindowPb, version Qt_5_PRIVATE_API (fatal)
     16107:
     16107:     file=/nix/store/wmv4499lyqzywqxi59wrsr3zdn8qryk1-qtbase-5.12.7-bin/lib/qt-5.12.7/plugins/platforms/libqxcb.so [0];  destroying link map
```
