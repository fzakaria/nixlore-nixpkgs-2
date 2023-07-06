From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] qradiolink: add mainProgram to meta
Date: Thu, 06 Jul 2023 18:56:32 +0000
Message-ID: <241963.patch.9a35f7e3d090@nixpkgs.nixlore.dev>
In-Reply-To: <241963@nixpkgs.nixlore.dev>
References: <241963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241963/commits/9a35f7e3d0908b22c55ce5295c7afe47af9dec78
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/radio/qradiolink/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/radio/qradiolink/default.nix b/pkgs/applications/radio/qradiolink/default.nix
index 1bfb4c74f633..471ed1b82b5a 100644
--- a/pkgs/applications/radio/qradiolink/default.nix
+++ b/pkgs/applications/radio/qradiolink/default.nix
@@ -83,5 +83,6 @@ gnuradio3_8.pkgs.mkDerivation rec {
     license = licenses.agpl3;
     maintainers = [ maintainers.markuskowa ];
     platforms = platforms.linux;
+    mainProgram = "qradiolink";
   };
 }
