From: "a-kenji" <aks.kenji@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] update: git-blame-ignore-revs
Date: Fri, 29 Jul 2022 09:11:45 +0000
Message-ID: <183613.patch.38b70ee94112@nixpkgs.nixlore.dev>
In-Reply-To: <183613@nixpkgs.nixlore.dev>
References: <183613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183613/commits/38b70ee94112912c774e81cd105be2cf3a356a2e
X-GitHub-Login: a-kenji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .git-blame-ignore-revs | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/.git-blame-ignore-revs b/.git-blame-ignore-revs
index 15be142ef036..c5c94341a937 100644
--- a/.git-blame-ignore-revs
+++ b/.git-blame-ignore-revs
@@ -36,3 +36,6 @@ d08ede042b74b8199dc748323768227b88efcf7c
 
 # fix indentation in mk-python-derivation.nix
 d1c1a0c656ccd8bd3b25d3c4287f2d075faf3cf3
+
+# fix style in nixos/modules/services/web-apps/lemmy.nix
+c0f0b4ef0bc01e446c94bfe705425eeb138d6b0d
