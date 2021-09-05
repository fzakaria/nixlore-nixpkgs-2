From: "pshirshov" <pshirshov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Megasync: autostart doesn't work
Date: Sun, 05 Sep 2021 11:50:30 +0000
Message-ID: <136778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136778
X-GitHub-Login: pshirshov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Megasync creates .desktop file with pre-hardcoded path to its binary in /usr/bin. /usr/bin is empty on NixOS and the path needs to be retrieved programmatically instead of being hardcoded.

I've created an upstream ticket: https://github.com/meganz/MEGAsync/issues/616

Though it makes sense to patch the applicaiton on nixpkgs level, mega is known to be hesitant to deliver minor patches.

Possibly related: Possibly related: NixOS/nixpkgs#94954

---
GitHub: https://github.com/NixOS/nixpkgs/issues/136778
