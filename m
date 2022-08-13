From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3.pkgs.mistune: make 2.0 default
Date: Sat, 13 Aug 2022 13:30:26 +0000
Message-ID: <186448.patch.fce225b5a856@nixpkgs.nixlore.dev>
In-Reply-To: <186448@nixpkgs.nixlore.dev>
References: <186448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186448/commits/fce225b5a8566ce698b6837df2f5d01b3bee0066
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mistune/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/mistune/default.nix b/pkgs/development/python-modules/mistune/default.nix
index 515844443f12..97787b1ba315 100644
--- a/pkgs/development/python-modules/mistune/default.nix
+++ b/pkgs/development/python-modules/mistune/default.nix
@@ -11,5 +11,5 @@ self: rec {
     sha256 = "sha256-nuCmYFPiJnq6dyxx4GiR+o8a9tSwHV6E4me0Vw1NmAg=";
     format = "pyproject";
   };
-  mistune = mistune_0_8;
+  mistune = mistune_2_0;
 }
