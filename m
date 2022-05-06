From: "marcosrdac" <marcosrdac@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] licences: add nvidia-warp
Date: Fri, 06 May 2022 22:31:48 +0000
Message-ID: <171873.patch.c3abcbd70c54@nixpkgs.nixlore.dev>
In-Reply-To: <171873@nixpkgs.nixlore.dev>
References: <171873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171873/commits/c3abcbd70c5438b04454b9549e2ef15c9e5f9bb5
X-GitHub-Login: marcosrdac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/licenses.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/lib/licenses.nix b/lib/licenses.nix
index 2928d11d8b22..20cfa9c2be30 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -653,6 +653,11 @@ in mkLicense lset) ({
     fullName = "Non-Profit Open Software License 3.0";
   };
 
+  nvidia-warp = {
+    fullName = "NVIDIA Source Code License for Warp";
+    url = "https://github.com/NVIDIA/warp/blob/main/LICENSE.md";
+  };
+
   obsidian = {
     fullName = "Obsidian End User Agreement";
     url = "https://obsidian.md/eula";
