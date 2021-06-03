From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] home-assistant: enable meteoclimatic tests
Date: Thu, 03 Jun 2021 11:19:29 +0000
Message-ID: <125485.patch.41fa85575784@nixpkgs.nixlore.dev>
In-Reply-To: <125485@nixpkgs.nixlore.dev>
References: <125485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125485/commits/41fa85575784f84378bb996a6ecf8a29f28c34e3
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
index 6f06ec0a823c..94cc0ac449ae 100644
--- a/pkgs/servers/home-assistant/default.nix
+++ b/pkgs/servers/home-assistant/default.nix
@@ -471,6 +471,7 @@ in with py.pkgs; buildPythonApplication rec {
     "meraki"
     "met"
     "met_eireann"
+    "meteoclimatic"
     "microsoft_face"
     "microsoft_face_detect"
     "microsoft_face_identify"
