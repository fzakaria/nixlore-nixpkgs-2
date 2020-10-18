From: "marius david" <mariusdavid@laposte.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libreoffice-qt: fix compilation
Date: Sun, 18 Oct 2020 18:44:21 +0000
Message-ID: <101020.patch.6fff8726ea08@nixpkgs.nixlore.dev>
In-Reply-To: <101020@nixpkgs.nixlore.dev>
References: <101020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101020/commits/6fff8726ea08c16a874f1f5b9b586a294eeae3e6
X-GitHub-Login: jmpunkt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6e72633c4202e1a22bbd0d3d7950e92e6de73f1d)
---
 pkgs/top-level/all-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2fa3e2ce7d33..7b051bb7f10f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -21614,6 +21614,7 @@ in
       (libreoffice-args // {
         kdeIntegration = true;
         variant = "fresh";
+        jdk = jdk11;
       });
   });
 
