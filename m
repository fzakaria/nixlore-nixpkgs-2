From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] mmtc: add maintainers
Date: Wed, 02 Dec 2020 15:15:08 +0000
Message-ID: <105702.patch.3236f9e037c0@nixpkgs.nixlore.dev>
In-Reply-To: <105702@nixpkgs.nixlore.dev>
References: <105702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105702/commits/3236f9e037c09192845134426dd0a8cb1ce1b7b3
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/mmtc/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/audio/mmtc/default.nix b/pkgs/applications/audio/mmtc/default.nix
index e441274e0e7b..a4fde68735c3 100644
--- a/pkgs/applications/audio/mmtc/default.nix
+++ b/pkgs/applications/audio/mmtc/default.nix
@@ -33,6 +33,6 @@ in rustPlatform.buildRustPackage.override {
       "Minimal mpd terminal client that aims to be simple yet highly configurable";
     homepage = "https://github.com/figsoda/mmtc";
     license = licenses.mpl20;
-    maintainers = [ ];
+    maintainers = with maintainers; [ figsoda ];
   };
 }
