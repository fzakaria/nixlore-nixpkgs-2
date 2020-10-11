From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hubsrht: 0.10.6 -> 0.11.5
Date: Sun, 11 Oct 2020 13:58:18 +0000
Message-ID: <100243.patch.3eea5bad2ac6@nixpkgs.nixlore.dev>
In-Reply-To: <100243@nixpkgs.nixlore.dev>
References: <100243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100243/commits/3eea5bad2ac628177e883f060dd7d3bb8a7fd164
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/version-management/sourcehut/hub.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/version-management/sourcehut/hub.nix b/pkgs/applications/version-management/sourcehut/hub.nix
index 0b671940ec05..5c9736564c39 100644
--- a/pkgs/applications/version-management/sourcehut/hub.nix
+++ b/pkgs/applications/version-management/sourcehut/hub.nix
@@ -4,12 +4,12 @@
 
 buildPythonPackage rec {
   pname = "hubsrht";
-  version = "0.10.6";
+  version = "0.11.5";
 
   src = fetchgit {
     url = "https://git.sr.ht/~sircmpwn/hub.sr.ht";
     rev = version;
-    sha256 = "N54GOk9pxwoF1Wv0ZSe4kIAPBLl/zHrSu8OlKBkacVg=";
+    sha256 = "0cysdfy1z69jaizblbq0ywpcvcnx57rlzg42k98kd9w2mqzj5173";
   };
 
   nativeBuildInputs = srht.nativeBuildInputs;
