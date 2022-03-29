From: "bb2020" <bb2020@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xkeysnail: update example config
Date: Tue, 29 Mar 2022 15:40:00 +0000
Message-ID: <166273.patch.796056a4b972@nixpkgs.nixlore.dev>
In-Reply-To: <166273@nixpkgs.nixlore.dev>
References: <166273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166273/commits/796056a4b97228d32b506f12f4a13c073c303585
X-GitHub-Login: bb2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/X11/xkeysnail/browser-emacs-bindings.py | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/X11/xkeysnail/browser-emacs-bindings.py b/pkgs/tools/X11/xkeysnail/browser-emacs-bindings.py
index 899a176fb0e3..347ac17d33fc 100644
--- a/pkgs/tools/X11/xkeysnail/browser-emacs-bindings.py
+++ b/pkgs/tools/X11/xkeysnail/browser-emacs-bindings.py
@@ -20,7 +20,7 @@ def aa_flipmark():
         transform._mark_set = not transform._mark_set;
     return _aa_flipmark
 
-define_keymap(re.compile("Google-chrome|Chromium-browser|firefox-default"), {
+define_keymap(re.compile("Google-chrome|Chromium-browser|firefox"), {
     K("C-b"): with_mark(K("left")),
     K("C-f"): with_mark(K("right")),
     K("C-p"): with_mark(K("up")),
