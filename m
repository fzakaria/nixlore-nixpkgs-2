From: "Renaud" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] timetagger: use SPDX 3.0 license identifier
Date: Tue, 25 Jan 2022 22:11:59 +0000
Message-ID: <156774.patch.a503fe046041@nixpkgs.nixlore.dev>
In-Reply-To: <156774@nixpkgs.nixlore.dev>
References: <156774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156774/commits/a503fe0460411a42a2abed550aac4c0e6c8af26b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/timetagger/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/timetagger/default.nix b/pkgs/development/python-modules/timetagger/default.nix
index 1b1460ae0e05..d8cc7a9e0117 100644
--- a/pkgs/development/python-modules/timetagger/default.nix
+++ b/pkgs/development/python-modules/timetagger/default.nix
@@ -43,7 +43,7 @@ python3Packages.buildPythonPackage rec {
 
   meta = with lib; {
     homepage = "https://timetagger.app";
-    license = licenses.gpl3;
+    license = licenses.gpl3Only;
     description = "Tag your time, get the insight";
     maintainers = with maintainers; [ matthiasbeyer ];
   };
