From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 45/69] pythonPackages.google_cloud_org_policy: Add SuperSandro2000 as maintainer
Date: Wed, 06 Jan 2021 00:45:28 +0000
Message-ID: <108536.patch.6eae485e9fb1@nixpkgs.nixlore.dev>
In-Reply-To: <108536@nixpkgs.nixlore.dev>
References: <108536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108536/commits/6eae485e9fb1a8cc670e59628d7b6bf9572b9687
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/google_cloud_org_policy/default.nix          | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/google_cloud_org_policy/default.nix b/pkgs/development/python-modules/google_cloud_org_policy/default.nix
index 4a84053ec604..033706fa4ffd 100644
--- a/pkgs/development/python-modules/google_cloud_org_policy/default.nix
+++ b/pkgs/development/python-modules/google_cloud_org_policy/default.nix
@@ -20,6 +20,6 @@ buildPythonPackage rec {
     description = "Protobufs for Google Cloud Organization Policy.";
     homepage = "https://github.com/googleapis/python-org-policy";
     license = licenses.asl20;
-    maintainers = with maintainers; [ austinbutler ];
+    maintainers = with maintainers; [ austinbutler SuperSandro2000 ];
   };
 }
