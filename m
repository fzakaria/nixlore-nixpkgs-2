From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zlib: 1.2.11 -> 1.2.12 (security, CVE-2018-25032)
Date: Tue, 05 Apr 2022 07:49:23 +0000
Message-ID: <166451.c1088375992@nixpkgs.nixlore.dev>
In-Reply-To: <166451@nixpkgs.nixlore.dev>
References: <166451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166451#issuecomment-1088375992
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * [ ]  `qt5.qtbase` can no longer find zlib on x86_64-darwin.  Example 21.11 log: https://hydra.nixos.org/build/171602278

The Qt-bundled zlib was updated in
https://code.qt.io/cgit/qt/qtbase.git/commit/?id=a0a2bf2d95d4fcd468b6ce3c2e728d95425dd760 
which says `Pick-to: 6.2 6.3 6.3.0 5.15` but it seems there is no pick to any Qt5 version (least 5.12.10, which is in our stable).
