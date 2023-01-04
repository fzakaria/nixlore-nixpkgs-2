From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/10] pkgsStatic.wpa_supplicant: fix build
Date: Wed, 04 Jan 2023 20:43:26 +0000
Message-ID: <209084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209084
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Static build has less features enabled, since full set pulls dependency
on system which does not support static build by design.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/209084
base-commit: 6f63cf864fe9f792c4efc52b578c7f3335ec3129
