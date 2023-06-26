From: "justinlime" <justinlime1999@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Added Maxfetch
Date: Mon, 26 Jun 2023 20:00:13 +0000
Message-ID: <239992.patch.9c0e4de3c52b@nixpkgs.nixlore.dev>
In-Reply-To: <239992@nixpkgs.nixlore.dev>
References: <239992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239992/commits/9c0e4de3c52b29ffff4da2cefeda9bcb7987513b
X-GitHub-Login: justinlime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fdeaa125e6f7..0b350f8a270d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5561,6 +5561,8 @@ with pkgs;
 
   mat2 = with python3.pkgs; toPythonApplication mat2;
 
+  maxfetch = callPackage ../misc/maxfetch { };
+
   maxcso = callPackage ../tools/archivers/maxcso { };
 
   medusa = callPackage ../tools/security/medusa { };
