From: "Daniel Fitzpatrick" <crinklywrappr@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] add tdfgo top-level entry
Date: Fri, 26 Aug 2022 04:14:41 +0000
Message-ID: <188351.patch.7a811258f1c2@nixpkgs.nixlore.dev>
In-Reply-To: <188351@nixpkgs.nixlore.dev>
References: <188351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188351/commits/7a811258f1c260344180746254f606d93ab84533
X-GitHub-Login: crinklywrappr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b9c5cbccf78a..121efb415ad8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12059,6 +12059,8 @@ with pkgs;
 
   td = callPackage ../tools/misc/td { };
 
+  tdfgo = callPackage ../tools/misc/tdfgo { };
+
   tftp-hpa = callPackage ../tools/networking/tftp-hpa {};
 
   tigervnc = callPackage ../tools/admin/tigervnc {};
