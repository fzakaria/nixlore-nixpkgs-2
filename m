From: "ckie" <git-525ff67@ckie.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] pkgs-lib.formats: add note about missing `pkgs` quirk
Date: Sun, 30 Jul 2023 00:09:42 +0000
Message-ID: <246115.patch.5707d01df2f0@nixpkgs.nixlore.dev>
In-Reply-To: <246115@nixpkgs.nixlore.dev>
References: <246115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246115/commits/5707d01df2f08e0be3e70898f7648fc4ba341316
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/pkgs-lib/formats.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
index 44d4cc733078..3cbda3a7ebdd 100644
--- a/pkgs/pkgs-lib/formats.nix
+++ b/pkgs/pkgs-lib/formats.nix
@@ -28,6 +28,11 @@ rec {
       generate = ...;
 
     });
+
+  Please note that `pkgs` may not always be available for use due to the split
+  options doc build introduced in fc614c37c653, so lazy evaluation of only the
+  'type' field is required.
+
   */
 
 
