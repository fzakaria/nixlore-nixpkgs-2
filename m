From: "Nadim Kobeissi" <nadim@symbolic.software>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] verifpal: 0.27.0 > 0.27.2
Date: Sun, 27 Aug 2023 19:16:19 +0000
Message-ID: <251836.patch.463e69a811e7@nixpkgs.nixlore.dev>
In-Reply-To: <251836@nixpkgs.nixlore.dev>
References: <251836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251836/commits/463e69a811e7d359d86d5c27fcc03c2771ce8cc6
X-GitHub-Login: nadimkobeissi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/verifpal/default.nix | 2 ++
 1 file changed, 2 insertions(+)
 create mode 100644 pkgs/tools/security/verifpal/default.nix

diff --git a/pkgs/tools/security/verifpal/default.nix b/pkgs/tools/security/verifpal/default.nix
new file mode 100644
index 0000000000000..469c3f9b1dd3e
--- /dev/null
+++ b/pkgs/tools/security/verifpal/default.nix
@@ -0,0 +1,2 @@
+{ pkgs ? import <nixpkgs> {} }:
+pkgs.callPackage ./derivation.nix {}
