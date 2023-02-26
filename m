From: "Dacio Romero" <dacioromero@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] psst: add wmclass to desktop file
Date: Sun, 26 Feb 2023 23:15:25 +0000
Message-ID: <218524.patch.2fbd40c40065@nixpkgs.nixlore.dev>
In-Reply-To: <218524@nixpkgs.nixlore.dev>
References: <218524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218524/commits/2fbd40c40065e54e1adcc2ae842a28aad9e20c3b
X-GitHub-Login: dacioromero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/psst/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/audio/psst/default.nix b/pkgs/applications/audio/psst/default.nix
index 9e7795401aa3..304585e2c0a0 100644
--- a/pkgs/applications/audio/psst/default.nix
+++ b/pkgs/applications/audio/psst/default.nix
@@ -10,6 +10,7 @@ let
     categories = [ "Audio" "AudioVideo" ];
     icon = "psst";
     terminal = false;
+    startupWMClass = "psst-gui";
   };
 
 in
