From: =?utf-8?q?Chris_W=C3=B6gi?= <789@c-w.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] erlang_26: fix missing package
Date: Fri, 16 Jun 2023 06:54:01 +0000
Message-ID: <238056.patch.3a74d25f1133@nixpkgs.nixlore.dev>
In-Reply-To: <238056@nixpkgs.nixlore.dev>
References: <238056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238056/commits/3a74d25f11337243d124191b99fe86895436cfec
X-GitHub-Login: cw789
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b367984fe4b8..af10a93a7403 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17082,7 +17082,7 @@ with pkgs;
   };
 
   inherit (beam.interpreters)
-    erlang erlang_25 erlang_24 erlang_23
+    erlang erlang_26 erlang_25 erlang_24 erlang_23
     erlang_odbc erlang_javac erlang_odbc_javac
     elixir elixir_1_14 elixir_1_13 elixir_1_12 elixir_1_11 elixir_1_10
     elixir-ls;
