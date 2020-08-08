From: "Elliott Villars" <elliottvillars@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3.8-hdlparse: init at 1.0.4
Date: Sat, 08 Aug 2020 19:31:50 +0000
Message-ID: <94961.patch.5379f74b4c35@nixpkgs.nixlore.dev>
In-Reply-To: <94961@nixpkgs.nixlore.dev>
References: <94961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94961/commits/5379f74b4c358bb07a41f0092e7adc09448b4e5b
X-GitHub-Login: elliottvillars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Elliott Villars <elliottvillars@gmail.com>
---
 pkgs/development/python-modules/hdlparse/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/hdlparse/default.nix b/pkgs/development/python-modules/hdlparse/default.nix
index d56558181229..a1d2dde40be0 100644
--- a/pkgs/development/python-modules/hdlparse/default.nix
+++ b/pkgs/development/python-modules/hdlparse/default.nix
@@ -15,7 +15,7 @@ buildPythonPackage rec {
 		description = "Hdlparse is a simple package implementing a rudimentary parser for VHDL and Verilog.";
 		license = licenses.mit;
 		maintainers = with maintainers; [
-			Necryotiks
+			elliottvillars
 		];
 	};
 }
