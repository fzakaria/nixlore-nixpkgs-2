From: "sielicki" <sielicki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nvimpager: unbreak darwin
Date: Sun, 07 Aug 2022 02:42:36 +0000
Message-ID: <185500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185500
X-GitHub-Login: sielicki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Breakage was caused by a call to `script -c` which is unique to util-linux.
Use a naked call instead on darwin.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/185500
base-commit: 9eb107c54ea7e9dae818e8460c77b01edd32e802
