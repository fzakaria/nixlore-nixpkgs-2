From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 54/66] python3Packages.elastic-transport_9: allow local networking on darwin
Date: Sun, 13 Dec 2026 20:12:51 +0000
Message-ID: <601992.patch.e3a01b39af51@nixpkgs.nixlore.dev>
In-Reply-To: <601992@nixpkgs.nixlore.dev>
References: <601992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601992/commits/e3a01b39af51b907b2bcf1d08eca4c943ea5b32b
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/elastic-transport/9.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/elastic-transport/9.nix b/pkgs/development/python-modules/elastic-transport/9.nix
index aac391b98cc6..0ecdb1b0baae 100644
--- a/pkgs/development/python-modules/elastic-transport/9.nix
+++ b/pkgs/development/python-modules/elastic-transport/9.nix
@@ -41,6 +41,8 @@ buildPythonPackage (finalAttrs: {
     urllib3
   ];
 
+  __darwinAllowLocalNetworking = true;
+
   nativeCheckInputs = [
     aiohttp
     mock
