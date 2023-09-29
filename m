From: "pshirshov" <pshirshov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: keyd configuration is order-sensitive but the order is not being preserved
Date: Fri, 29 Sep 2023 18:53:49 +0000
Message-ID: <258083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258083
X-GitHub-Login: pshirshov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Composite layers in keyd MUST always be defined after regular layers (see
https://github.com/rvaiya/keyd/blob/6dc2d5c4ea76802fd192b143bdd53b1787fd6deb/docs/keyd.scdoc#L235 )

Currently it seems to be impossible to keep the settings order

@woojiq

---
GitHub: https://github.com/NixOS/nixpkgs/issues/258083
