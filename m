From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 38/66] python3Packages.samsungtvws: allow local networking on darwin
Date: Sun, 13 Dec 2026 20:12:35 +0000
Message-ID: <601992.patch.5a5c566d23f3@nixpkgs.nixlore.dev>
In-Reply-To: <601992@nixpkgs.nixlore.dev>
References: <601992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601992/commits/5a5c566d23f311327c0409c72c42f0015294f6cb
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/samsungtvws/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/samsungtvws/default.nix b/pkgs/development/python-modules/samsungtvws/default.nix
index 097b3aabca40..5093b18077b0 100644
--- a/pkgs/development/python-modules/samsungtvws/default.nix
+++ b/pkgs/development/python-modules/samsungtvws/default.nix
@@ -55,6 +55,8 @@ buildPythonPackage (finalAttrs: {
     ];
   };
 
+  __darwinAllowLocalNetworking = true;
+
   nativeCheckInputs = [
     aiointercept
     aioresponses
