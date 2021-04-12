From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3.pkgs.twilio: remove myself as maintainer
Date: Mon, 12 Apr 2021 22:16:04 +0000
Message-ID: <119268.patch.214e7a888b9a@nixpkgs.nixlore.dev>
In-Reply-To: <119268@nixpkgs.nixlore.dev>
References: <119268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119268/commits/214e7a888b9a9597b364b9ede1785168131e186d
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't really use this software anymay, and so far r-ryantm has done
great mainainership.
---
 pkgs/development/python-modules/twilio/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/twilio/default.nix b/pkgs/development/python-modules/twilio/default.nix
index a010c43e21e2..367117e17e83 100644
--- a/pkgs/development/python-modules/twilio/default.nix
+++ b/pkgs/development/python-modules/twilio/default.nix
@@ -41,6 +41,6 @@ buildPythonPackage rec {
     description = "Twilio API client and TwiML generator";
     homepage = "https://github.com/twilio/twilio-python/";
     license = licenses.mit;
-    maintainers = with maintainers; [ flokli ];
+    maintainers = with maintainers; [ ];
   };
 }
