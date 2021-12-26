From: "Moredread" <Moredread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mediathekview: log4j backport needed
Date: Sun, 26 Dec 2021 17:38:27 +0000
Message-ID: <152259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/152259
X-GitHub-Login: Moredread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

mediathekview might be affected, the latest version 13.8.1 patched the distributed log4j version https://mediathekview.de/changelog/13-8-1/

As it also updated compatibility to Java 17, and no working Java 17 distribution is in 21.11 or master atm, I'm still working on how to best address this.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/152259
