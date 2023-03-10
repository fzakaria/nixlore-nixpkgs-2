From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] fishPlugins.autopair: add figsoda as a maintainer
Date: Fri, 10 Mar 2023 18:12:25 +0000
Message-ID: <220522.patch.b18978c3f3c8@nixpkgs.nixlore.dev>
In-Reply-To: <220522@nixpkgs.nixlore.dev>
References: <220522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220522/commits/b18978c3f3c8f4927b3491afa801a23ac00fb437
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/fish/plugins/autopair.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/shells/fish/plugins/autopair.nix b/pkgs/shells/fish/plugins/autopair.nix
index 3151d5838b20..50b5a30b1d93 100644
--- a/pkgs/shells/fish/plugins/autopair.nix
+++ b/pkgs/shells/fish/plugins/autopair.nix
@@ -15,6 +15,6 @@ buildFishPlugin rec {
     description = "Auto-complete matching pairs in the Fish command line";
     homepage = "https://github.com/jorgebucaran/autopair.fish";
     license = licenses.mit;
-    maintainers = with maintainers; [ kidonng thehedgeh0g ];
+    maintainers = with maintainers; [ figsoda kidonng thehedgeh0g ];
   };
 }
