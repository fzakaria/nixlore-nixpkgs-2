From: "French-isotope" <83166352+French-isotope@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] Add fbtftp helper to python-package
Date: Tue, 27 Apr 2021 14:04:11 +0000
Message-ID: <120871.patch.02f8e51123c7@nixpkgs.nixlore.dev>
In-Reply-To: <120871@nixpkgs.nixlore.dev>
References: <120871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120871/commits/02f8e51123c723f08be621c8fa92ade76f756cc4
X-GitHub-Login: French-isotope
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6e3fe3260e89..3acab00dd43b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2307,6 +2307,8 @@ in {
 
   fb-re2 = callPackage ../development/python-modules/fb-re2 { };
 
+  fbtftp = callPackage ../development/python-modules/fbtftp { };
+
   fe25519 = callPackage ../development/python-modules/fe25519 { };
 
   feedgen = callPackage ../development/python-modules/feedgen { };
