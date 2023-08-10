From: "Leah Amelia Chen" <hi@pluie.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] fcitx5: include sayura in update.py
Date: Thu, 10 Aug 2023 08:46:34 +0000
Message-ID: <248318.patch.0a69e8df160f@nixpkgs.nixlore.dev>
In-Reply-To: <248318@nixpkgs.nixlore.dev>
References: <248318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248318/commits/0a69e8df160fd3268fa49ab7df76b576444953d9
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/inputmethods/fcitx5/update.py | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/inputmethods/fcitx5/update.py b/pkgs/tools/inputmethods/fcitx5/update.py
index 6c745ef7dbec..852823ca7311 100755
--- a/pkgs/tools/inputmethods/fcitx5/update.py
+++ b/pkgs/tools/inputmethods/fcitx5/update.py
@@ -20,6 +20,7 @@ REPOS = [
         "fcitx5-m17n",
         "fcitx5-qt",
         "fcitx5-rime",
+        "fcitx5-sayura",
         "fcitx5-skk",
         "fcitx5-table-extra",
         "fcitx5-table-other",
