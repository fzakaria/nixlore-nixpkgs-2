From: "Elliott Villars" <elliottvillars@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3.8-hdlparse: init at 1.0.4
Date: Sat, 08 Aug 2020 19:17:39 +0000
Message-ID: <94956.patch.61a07487c7f9@nixpkgs.nixlore.dev>
In-Reply-To: <94956@nixpkgs.nixlore.dev>
References: <94956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94956/commits/61a07487c7f9a76f60fd4592f03bd08b93b42d14
X-GitHub-Login: elliottvillars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Elliott Villars <elliottvillars@gmail.com>
---
 pkgs/development/python-modules/hdlparse/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/hdlparse/default.nix b/pkgs/development/python-modules/hdlparse/default.nix
index d56558181229..73ee7c1b6ce5 100644
--- a/pkgs/development/python-modules/hdlparse/default.nix
+++ b/pkgs/development/python-modules/hdlparse/default.nix
@@ -14,8 +14,8 @@ buildPythonPackage rec {
 		homepage = https://kevinpt.github.io/hdlparse/;
 		description = "Hdlparse is a simple package implementing a rudimentary parser for VHDL and Verilog.";
 		license = licenses.mit;
-		maintainers = with maintainers; [
-			Necryotiks
+		maintainers = with maintainers; [	
+			elliottvillars
 		];
 	};
 }
