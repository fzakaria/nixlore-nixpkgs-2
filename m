From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/37] mirage-im: fix evaluation
Date: Tue, 03 Nov 2020 11:05:48 +0000
Message-ID: <102613.patch.0b98236ceb11@nixpkgs.nixlore.dev>
In-Reply-To: <102613@nixpkgs.nixlore.dev>
References: <102613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102613/commits/0b98236ceb116b6ddc8b46cd1d37f887cf639130
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/mirage/default.nix            | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/mirage/default.nix b/pkgs/applications/networking/instant-messengers/mirage/default.nix
index f951212f9a90..27076f91f51b 100644
--- a/pkgs/applications/networking/instant-messengers/mirage/default.nix
+++ b/pkgs/applications/networking/instant-messengers/mirage/default.nix
@@ -34,8 +34,6 @@ mkDerivation rec {
 
   requiredPythonModules = pypkgs;
 
-  requiredPythonModules = pypkgs;
-
   qmakeFlags = [ "PREFIX=${placeholder "out"}" ];
 
   dontWrapQtApps = true;
