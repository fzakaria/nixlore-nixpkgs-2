From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] treewide: rename "withX" option to "x11Support"
Date: Thu, 16 Jun 2022 02:42:14 +0000
Message-ID: <177832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177832
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some packages used "withX" option to enable or disable support for x11, but
most were using x11Support. This commit makes them all uniform.

This is no-rebuild commit.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/177832
base-commit: 47e5bede0936d2eba746b9a79eead49d97ebcc2b
