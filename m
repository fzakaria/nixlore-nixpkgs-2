From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kicad: 7.0.7 -> 7.0.7
Date: Fri, 22 Sep 2023 23:57:11 +0000
Message-ID: <256786.patch.42514ea8dcc3@nixpkgs.nixlore.dev>
In-Reply-To: <256786@nixpkgs.nixlore.dev>
References: <256786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256786/commits/42514ea8dcc35ddabd9c546bd6fd409904f5558e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/electronics/kicad/versions.nix    | 20 +++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/pkgs/applications/science/electronics/kicad/versions.nix b/pkgs/applications/science/electronics/kicad/versions.nix
index 9c98d7302f2b..9c26d1444af4 100644
--- a/pkgs/applications/science/electronics/kicad/versions.nix
+++ b/pkgs/applications/science/electronics/kicad/versions.nix
@@ -25,23 +25,23 @@
   };
   "kicad-unstable" = {
     kicadVersion = {
-      version =			"2023-08-15";
+      version =			"2023-09-22";
       src = {
-        rev =			"e0d4cf2d5b023a7e5b70d854452376aa3510acd8";
-        sha256 =		"0666j4q3vz24smcjw9m4ib3ca2dqiqgx2amhv7ys4rzqb6v2pvn2";
+        rev =			"ac9a863496d300a3e378d22372f4d5dc298f0851";
+        sha256 =		"1sfg61fjj8i27903n320b8lm5gcfh09zvljlnspvskfa1mca0qay";
       };
     };
     libVersion = {
-      version =			"2023-08-15";
+      version =			"2023-09-22";
       libSources = {
-        symbols.rev =		"06d20a4b9f7e5375329194d141b096dcdcb7518a";
-        symbols.sha256 =	"1wr754m4ykidds3i14gqhvyrj3mbkchp2hkfnr0rjsdaqf4zmqdf";
+        symbols.rev =		"867f4b943d56078168c4fdd9a6888688e72f6908";
+        symbols.sha256 =	"0lxmzcljdrcp0mg8vc07wvaqsx5ny4x71bd1rjfdb2apw3wwv1pq";
         templates.rev =		"867eef383a0f61015cb69677d5c632d78a2ea01a";
         templates.sha256 =	"1qi20mrsfn4fxmr1fyphmil2i9p2nzmwk5rlfchc5aq2194nj3lq";
-        footprints.rev =	"5d2ac73ae72bfe8b8ee9eeb081a7851b2ca84c24";
-        footprints.sha256 =	"1qg016ysf0ddm3bd5bkjawlrc0z4r3zhmdjkqkwaaaydnpwp23qz";
-        packages3d.rev =	"f1dae9f95e59216f3b974f585e5b420db853da9e";
-        packages3d.sha256 =	"0ciri6lhnh0w9i00z167snj5acnjndi1rgmyls08p45zj4rma8y2";
+        footprints.rev =	"f61dc0a33c0346e60fc391b3192edba9f0a179b8";
+        footprints.sha256 =	"01xhjclvzlpblrfnmnkbp7jffc0w4npsrrhi1acaf3qn8v887azq";
+        packages3d.rev =	"8ad2046cbcfa6bcc81c0a9b2804418b009856f24";
+        packages3d.sha256 =	"0w7c3ycn72qd6x14gvkrj8q2l6xas6sylibnwmw7hnklj5irg0i2";
       };
     };
   };
