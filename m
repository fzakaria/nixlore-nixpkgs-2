From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pkgsStatic.wpa_supplicant: fix build
Date: Wed, 04 Jan 2023 21:57:36 +0000
Message-ID: <209094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209094
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Static build has less features enabled, since full set pulls dependency
on system which does not support static build by design.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/209094
base-commit: ccb3146bf27b954399648f7d12c3af8efeab1f13
