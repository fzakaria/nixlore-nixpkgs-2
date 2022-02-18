From: "MarekPasnikowski" <MarekPasnikowski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: KMail Renders Blank Messages
Date: Fri, 18 Feb 2022 10:51:35 +0000
Message-ID: <160599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160599
X-GitHub-Login: MarekPasnikowski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Description

The title says it all. Here is the corresponding upstream bug report: [ KDE Bug Tracker ]( https://bugs.kde.org/show_bug.cgi?id=446104).

The workaround of `QT_WEBENGINE_DISABLE_WAYLAND_WORKAROUND=1` solves the problem.

### Maintainers

@ttuegel @vandenoever @nyanloutre

---
GitHub: https://github.com/NixOS/nixpkgs/issues/160599
