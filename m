From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "[20.09] mutt: 1.14.7 -> 2.0.2"
Date: Sun, 22 Nov 2020 10:36:50 +0000
Message-ID: <104582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104582
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts the NixOS/nixpkgs#104422 which fixed CVE-2020-28896 by bumping mutt from 1.x to 2.x. 

Since the bump introduces breaking changes, the vulnerability with be addressed with a patch instead.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/104582
base-commit: 698572240315ad29cdc5b86162bd48ecfd30b284
