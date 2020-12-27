From: "Mauricio Scheffer" <mauricioscheffer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jetbrains.rider: 2020.2.4 -> 2020.3.1
Date: Sun, 27 Dec 2020 21:34:05 +0000
Message-ID: <107757.patch.d9dfb8200e86@nixpkgs.nixlore.dev>
In-Reply-To: <107757@nixpkgs.nixlore.dev>
References: <107757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107757/commits/d9dfb8200e86d54aba8bd823dd993313c4108e7c
X-GitHub-Login: mausch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/jetbrains/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/jetbrains/default.nix b/pkgs/applications/editors/jetbrains/default.nix
index 9638bea60c9a..de43aa34226f 100644
--- a/pkgs/applications/editors/jetbrains/default.nix
+++ b/pkgs/applications/editors/jetbrains/default.nix
@@ -386,12 +386,12 @@ in
 
   rider = buildRider rec {
     name = "rider-${version}";
-    version = "2020.2.4"; /* updated by script */
+    version = "2020.3.1"; /* updated by script */
     description = "A cross-platform .NET IDE based on the IntelliJ platform and ReSharper";
     license = stdenv.lib.licenses.unfree;
     src = fetchurl {
       url = "https://download.jetbrains.com/rider/JetBrains.Rider-${version}.tar.gz";
-      sha256 = "1anl48ifv5ayqn876dqckxc1b5fw1271pvamzf1vvk501wv6dpaf"; /* updated by script */
+      sha256 = "0946j0yd0jl25icqnvq4kzy4fqir7pwd82szzqnyk4226vf27csc"; /* updated by script */
     };
     wmClass = "jetbrains-rider";
     update-channel = "Rider RELEASE";
