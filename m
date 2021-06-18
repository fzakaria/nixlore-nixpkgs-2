From: =?utf-8?q?Robert_Sch=C3=BCtz?= <dev@schuetz-co.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] home-assistant: test mhz19 component
Date: Fri, 18 Jun 2021 14:17:44 +0000
Message-ID: <127361.patch.0dd87d9024db@nixpkgs.nixlore.dev>
In-Reply-To: <127361@nixpkgs.nixlore.dev>
References: <127361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127361/commits/0dd87d9024db5fb8ed1cfdde5f8c93523e4f8ea0
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
index 04a2aed97de5..6f401323aa9f 100644
--- a/pkgs/servers/home-assistant/default.nix
+++ b/pkgs/servers/home-assistant/default.nix
@@ -501,6 +501,7 @@ in with py.pkgs; buildPythonApplication rec {
     "met"
     "met_eireann"
     "meteoclimatic"
+    "mhz19"
     "microsoft_face"
     "microsoft_face_detect"
     "microsoft_face_identify"
