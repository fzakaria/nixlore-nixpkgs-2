From: "Bernardo Meurer" <bernardo@meurer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/13] octoprint.python.pkgs.abl-expert: 2019-12-21 -> 0.6
Date: Wed, 21 Oct 2020 07:17:13 +0000
Message-ID: <101238.patch.b9df9c74546f@nixpkgs.nixlore.dev>
In-Reply-To: <101238@nixpkgs.nixlore.dev>
References: <101238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101238/commits/b9df9c74546f915b0ca6f1991a543838211d6470
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/octoprint/plugins.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/misc/octoprint/plugins.nix b/pkgs/applications/misc/octoprint/plugins.nix
index 086605f70e40..aaf3c616cae2 100644
--- a/pkgs/applications/misc/octoprint/plugins.nix
+++ b/pkgs/applications/misc/octoprint/plugins.nix
@@ -165,12 +165,12 @@ in {
 
   abl-expert = buildPlugin rec {
     pname = "ABL_Expert";
-    version = "2019-12-21";
+    version = "0.6";
 
     src = fetchgit {
       url = "https://framagit.org/razer/Octoprint_ABL_Expert/";
-      rev = "f11fbe05088ad618bfd9d064ac3881faec223f33";
-      sha256 = "026r4prkyvwzxag5pv36455q7s3gaig37nmr2nbvhwq3d2lbi5s4";
+      rev = version;
+      sha256 = "0ij3rvdwya1sbymwm5swlh2j4jagb6fal945g88zrzh5xf26hzjh";
     };
 
     meta = with stdenv.lib; {
