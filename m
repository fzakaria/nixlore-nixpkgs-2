From: "Emelie Graven" <emelie@graven.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Add myself to maintainer list
Date: Wed, 15 Dec 2021 15:23:59 +0000
Message-ID: <150860.patch.cd47a6b077f3@nixpkgs.nixlore.dev>
In-Reply-To: <150860@nixpkgs.nixlore.dev>
References: <150860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150860/commits/cd47a6b077f38cb2232f5058f2449f0b3dc9eb7b
X-GitHub-Login: chgrv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 7adf629cc0ab..ae117786914e 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -3292,6 +3292,17 @@
     githubId = 428026;
     name = "embr";
   };
+  emgrav = {
+    name = "Emelie Graven"
+    email = "emelie@graven.dev";
+    matrix = "@emelie:graven.dev"
+    keys = [{
+      longkeyid = "ed25519/0x9DEBB56FE610BAD1";
+      fingerprint = "16D3 6E7B FBB0 0641 BBF6  574D 9DEB B56F E610 BAD1";
+    }];
+    github = "emgrav";
+    githubId = "614975"
+  };
   emily = {
     email = "nixpkgs@emily.moe";
     github = "emilazy";
