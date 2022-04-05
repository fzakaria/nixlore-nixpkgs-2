From: "xrelkd" <46590321+xrelkd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] berry: 0.1.10 -> 0.1.11
Date: Tue, 05 Apr 2022 14:58:37 +0000
Message-ID: <167358.patch.29c80c305815@nixpkgs.nixlore.dev>
In-Reply-To: <167358@nixpkgs.nixlore.dev>
References: <167358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167358/commits/29c80c305815a30c504c773cb674f8dcb4f285ea
X-GitHub-Login: xrelkd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/window-managers/berry/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/window-managers/berry/default.nix b/pkgs/applications/window-managers/berry/default.nix
index f6ba52013f6f..5c2c7dcb5ce4 100644
--- a/pkgs/applications/window-managers/berry/default.nix
+++ b/pkgs/applications/window-managers/berry/default.nix
@@ -15,13 +15,13 @@
 
 stdenv.mkDerivation rec {
   pname = "berry";
-  version = "0.1.10";
+  version = "0.1.11";
 
   src = fetchFromGitHub {
     owner = "JLErvin";
     repo = pname;
     rev = version;
-    hash = "sha256-6asph0QXzhmHuYcfrLcQ8RTP4QzX8m6AcCp5ImA++9M=";
+    hash = "sha256-cs1NVwaANMIteCQuGqPcEWuUbfJulhjmfWnlU8Eb2OM=";
   };
 
   nativeBuildInputs = [
