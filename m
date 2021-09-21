From: "Andrea Scarpino" <andrea@scarpino.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/11] Cleanup
Date: Tue, 21 Sep 2021 22:41:40 +0000
Message-ID: <138849.patch.229e4f30e42e@nixpkgs.nixlore.dev>
In-Reply-To: <138849@nixpkgs.nixlore.dev>
References: <138849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138849/commits/229e4f30e42e3fb383c885d78b1f0faecd1907d4
X-GitHub-Login: ilpianista
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ansible-compat/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/ansible-compat/default.nix b/pkgs/development/python-modules/ansible-compat/default.nix
index 7da69eeb639f..fed15c522d47 100644
--- a/pkgs/development/python-modules/ansible-compat/default.nix
+++ b/pkgs/development/python-modules/ansible-compat/default.nix
@@ -37,7 +37,7 @@ buildPythonPackage rec {
     description = "Radically simple IT automation";
     homepage = "https://www.ansible.com";
     license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ ilpianista ]; # if you're ok with it
+    maintainers = with maintainers; [ ilpianista ];
   };
 }
 
