From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] mmtc: add meta.changelog and meta.platforms I'm not sure what platforms exactly is it going to work on, so it's set to platforms.all so I can know which ones work
Date: Wed, 02 Dec 2020 15:15:09 +0000
Message-ID: <105702.patch.8775c44f4939@nixpkgs.nixlore.dev>
In-Reply-To: <105702@nixpkgs.nixlore.dev>
References: <105702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105702/commits/8775c44f4939bdbca62a703fa4b524e4d4915c8a
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/mmtc/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/audio/mmtc/default.nix b/pkgs/applications/audio/mmtc/default.nix
index a4fde68735c3..c1932856ef5f 100644
--- a/pkgs/applications/audio/mmtc/default.nix
+++ b/pkgs/applications/audio/mmtc/default.nix
@@ -32,7 +32,9 @@ in rustPlatform.buildRustPackage.override {
     description =
       "Minimal mpd terminal client that aims to be simple yet highly configurable";
     homepage = "https://github.com/figsoda/mmtc";
+    changelog = "https://github.com/figsoda/mmtc/blob/v${version}/CHANGELOG.md";
     license = licenses.mpl20;
     maintainers = with maintainers; [ figsoda ];
+    platforms = platforms.all;
   };
 }
