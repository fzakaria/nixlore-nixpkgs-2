From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] inngest: 1.45.1 -> 1.56.0
Date: Sun, 18 Oct 2026 04:47:58 +0000
Message-ID: <575488.patch.7f37d301ab39@nixpkgs.nixlore.dev>
In-Reply-To: <575488@nixpkgs.nixlore.dev>
References: <575488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575488/commits/7f37d301ab39abe09f4daf6892ef3952bd93606d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/inngest/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/in/inngest/package.nix b/pkgs/by-name/in/inngest/package.nix
index 25ff6ed5bee1..895e27329e4e 100644
--- a/pkgs/by-name/in/inngest/package.nix
+++ b/pkgs/by-name/in/inngest/package.nix
@@ -10,14 +10,14 @@
   testers,
 }:
 let
-  version = "1.45.1";
+  version = "1.56.0";
   websiteRev = "159c0ac611e85ec85ffe0a8c8bf2c4a0330bdb38";
 
   src = fetchFromGitHub {
     owner = "inngest";
     repo = "inngest";
     tag = "v${version}";
-    hash = "sha256-HdQHZb1JSPBe4zRbRSj4C2EtH91RUqZZxFHZpk5GRno=";
+    hash = "sha256-NTGQz2ChaKCsRdyXNeUrlErv96t+i/Dt9KTWyDHZgQ8=";
   };
 
   website = fetchFromGitHub {
@@ -42,7 +42,7 @@ let
       pnpm = pnpm_10;
       sourceRoot = "${finalAttrs.src.name}/ui";
       fetcherVersion = 4;
-      hash = "sha256-zYosPseMgRdMPB07BXwfVD3KPR+uLaltbuzxJburSr0=";
+      hash = "sha256-+Xf+spyIVdF3UdCXwpIjYiqXVVV6GQXkQFjL+2VB2XE=";
     };
     pnpmRoot = "ui";
 
