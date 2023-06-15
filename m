From: "Valentin Chassignol" <Vinetosdev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] maintainers: Add vinetos
Date: Thu, 15 Jun 2023 11:59:36 +0000
Message-ID: <237915.patch.a04b5cf56e0f@nixpkgs.nixlore.dev>
In-Reply-To: <237915@nixpkgs.nixlore.dev>
References: <237915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237915/commits/a04b5cf56e0feb5b64e91b33d40ce188136d473b
X-GitHub-Login: Vinetos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix                    | 6 ++++++
 pkgs/development/python-modules/altair/default.nix | 2 +-
 2 files changed, 7 insertions(+), 1 deletion(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 5af852c6eff4..6f7d53e158bd 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -16971,6 +16971,12 @@
       fingerprint = "AEF2 3487 66F3 71C6 89A7  3600 95A4 2FE8 3535 25F9";
     }];
   };
+  vinetos = {
+    name = "vinetos";
+    email = "vinetosdev@gmail.com";
+    github = "vinetos";
+    githubId = 10145351;
+  };
   vinnymeller = {
     email = "vinnymeller@proton.me";
     github = "vinnymeller";
diff --git a/pkgs/development/python-modules/altair/default.nix b/pkgs/development/python-modules/altair/default.nix
index 9324f9c8638d..82a4fc9d7848 100644
--- a/pkgs/development/python-modules/altair/default.nix
+++ b/pkgs/development/python-modules/altair/default.nix
@@ -69,6 +69,6 @@ buildPythonPackage rec {
     homepage = "https://altair-viz.github.io";
     downloadPage = "https://github.com/altair-viz/altair";
     license = licenses.bsd3;
-    maintainers = with maintainers; [ teh ];
+    maintainers = with maintainers; [ teh vinetos ];
   };
 }
