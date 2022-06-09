From: "Ryan Rix" <ryan@whatthefuck.computer>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] add myself as maintainer to beets.beetcamp
Date: Thu, 09 Jun 2022 01:48:10 +0000
Message-ID: <176978.patch.a4582c8f4c04@nixpkgs.nixlore.dev>
In-Reply-To: <176978@nixpkgs.nixlore.dev>
References: <176978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176978/commits/a4582c8f4c04a458c9bc3573dc34f914aa60ebcd
X-GitHub-Login: rrix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/audio/beets/plugins/beetcamp.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/audio/beets/plugins/beetcamp.nix b/pkgs/tools/audio/beets/plugins/beetcamp.nix
index 469d5a2c152d..9d92fd06a07b 100644
--- a/pkgs/tools/audio/beets/plugins/beetcamp.nix
+++ b/pkgs/tools/audio/beets/plugins/beetcamp.nix
@@ -33,5 +33,6 @@ python3Packages.buildPythonApplication {
     description = "Bandcamp autotagger plugin for beets.";
     license = lib.licenses.gpl2;
     inherit (beets.meta) platforms;
+    maintainers = with lib.maintainers; [ rrix ];
   };
 }
