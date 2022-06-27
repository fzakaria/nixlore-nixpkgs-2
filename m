From: "Nitish Kumar" <snapdgn@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] maintainers: add snapdgn
Date: Mon, 27 Jun 2022 19:03:07 +0000
Message-ID: <179364.patch.546489d01756@nixpkgs.nixlore.dev>
In-Reply-To: <179364@nixpkgs.nixlore.dev>
References: <179364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179364/commits/546489d01756f83bf085396a9ef728accaa4fa2b
X-GitHub-Login: snapdgn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 pkgs/top-level/all-packages.nix | 4 ++++
 2 files changed, 10 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 3dc92ba645e6..4d7f171a6eb0 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -11928,6 +11928,12 @@
     githubId = 602439;
     name = "Serguei Narojnyi";
   };
+  snapdgn = {
+    email = "snapdgn@proton.me";
+    name = "Nitish Kumar";
+    github = "snapdgn";
+    githubId = 85608760;
+  };
   snicket2100 = {
     email = "57048005+snicket2100@users.noreply.github.com";
     github = "snicket2100";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c79af200a9c5..b1755f3a60e3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -275,6 +275,10 @@ with pkgs;
 
   bingo = callPackage ../development/tools/bingo {};
 
+  binserve = callPackage ../servers/binserve {
+    inherit (darwin.apple_sdk.frameworks) CoreServices;
+  };
+
   bootstrap-studio = callPackage ../development/web/bootstrap-studio {};
 
   breakpad = callPackage ../development/misc/breakpad { };
