From: "Aidan Gauland" <aidalgol@fastmail.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rubyPackages.bulma-clean-theme: init at 0.13.1
Date: Sun, 12 Mar 2023 07:45:40 +0000
Message-ID: <220788.patch.6a611866aeae@nixpkgs.nixlore.dev>
In-Reply-To: <220788@nixpkgs.nixlore.dev>
References: <220788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220788/commits/6a611866aeaeb59941d286a1191d48533a2b131f
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/ruby-packages.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/top-level/ruby-packages.nix b/pkgs/top-level/ruby-packages.nix
index 5d8b2fd12c17..fd902c0293f1 100644
--- a/pkgs/top-level/ruby-packages.nix
+++ b/pkgs/top-level/ruby-packages.nix
@@ -222,6 +222,17 @@
     };
     version = "3.2.4";
   };
+  bulma-clean-theme = {
+    dependencies = ["jekyll" "jekyll-seo-tag"];
+    groups = ["default"];
+    platforms = [];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1qvnl0xgzxbgyniv5m52mm5mr4rmgn3mqx0qa9xhl3lj75mfdfgh";
+      type = "gem";
+    };
+    version = "0.13.1";
+  };
   byebug = {
     groups = ["default"];
     platforms = [];
