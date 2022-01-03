From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 38/42] fitnesstrax: mark broken, upstream no longer exists
Date: Mon, 03 Jan 2022 20:17:07 +0000
Message-ID: <153386.patch.b56d77ea3f0c@nixpkgs.nixlore.dev>
In-Reply-To: <153386@nixpkgs.nixlore.dev>
References: <153386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153386/commits/b56d77ea3f0ce00b43125e396a5c757b2085e932
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/fitnesstrax/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/misc/fitnesstrax/default.nix b/pkgs/applications/misc/fitnesstrax/default.nix
index ea1dd18d18c8..6d7c617f6288 100644
--- a/pkgs/applications/misc/fitnesstrax/default.nix
+++ b/pkgs/applications/misc/fitnesstrax/default.nix
@@ -41,5 +41,8 @@ rustPlatform.buildRustPackage rec {
     homepage = "https://github.com/luminescent-dreams/fitnesstrax";
     license = licenses.bsd3;
     maintainers = with maintainers; [ savannidgerinel ];
+
+    # https://github.com/luminescent-dreams/fitnesstrax/ no longer exists
+    broken = true;
   };
 }
