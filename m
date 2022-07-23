From: "Hugo Osvaldo Barrera" <hugo@whynothugo.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vimPlugins: resolve github repository redirects
Date: Sat, 23 Jul 2022 16:06:16 +0000
Message-ID: <182598.patch.52704e49782b@nixpkgs.nixlore.dev>
In-Reply-To: <182598@nixpkgs.nixlore.dev>
References: <182598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182598/commits/52704e49782b8ae294f682b3df5a7e088c400faa
X-GitHub-Login: WhyNotHugo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/deprecated.json | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/deprecated.json b/pkgs/applications/editors/vim/plugins/deprecated.json
index b185aa7483d8..a857f9d163fe 100644
--- a/pkgs/applications/editors/vim/plugins/deprecated.json
+++ b/pkgs/applications/editors/vim/plugins/deprecated.json
@@ -1,4 +1,8 @@
 {
+    "TrueZen-nvim": {
+        "date": "2022-07-23",
+        "new": "true-zen-nvim"
+    },
     "compe-tmux": {
         "date": "2021-12-21",
         "new": "cmp-tmux"
