From: "Jona Enzinger" <jona_enzinger@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] microsoft-edge: 102.0.1245.44 -> 104.0.1293.54
Date: Tue, 16 Aug 2022 15:16:00 +0000
Message-ID: <186981.patch.748f2f342c34@nixpkgs.nixlore.dev>
In-Reply-To: <186981@nixpkgs.nixlore.dev>
References: <186981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186981/commits/748f2f342c3471e16aad47d5584b72d1f8369fbf
X-GitHub-Login: JonaEnz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/browsers/microsoft-edge/default.nix   | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/networking/browsers/microsoft-edge/default.nix b/pkgs/applications/networking/browsers/microsoft-edge/default.nix
index c769937ee86b..6088d761748f 100644
--- a/pkgs/applications/networking/browsers/microsoft-edge/default.nix
+++ b/pkgs/applications/networking/browsers/microsoft-edge/default.nix
@@ -1,20 +1,20 @@
 {
   beta = import ./browser.nix {
     channel = "beta";
-    version = "103.0.1264.21";
+    version = "104.0.1293.44";
     revision = "1";
-    sha256 = "sha256:1336i0hy7xnla0pi4vahaxshhmivi1zljhaxyg63352bc7w9j64f";
+    sha256 = "sha256:01accsknks9ss2v9sn5lx5w1nrmn90rindi9jkfn5i387ssf8p4v";
   };
   dev = import ./browser.nix {
     channel = "dev";
-    version = "104.0.1287.1";
+    version = "105.0.1343.4";
     revision = "1";
-    sha256 = "sha256:10h360vfsfql42i6mpdvf8d0219506ipbk3hdpwl0jhlsphmhw61";
+    sha256 = "sha256:0bz2zx11v52izv2sf6q40jnpajmzw3r67h4ggmg0pw6g0d4ridva";
   };
   stable = import ./browser.nix {
     channel = "stable";
-    version = "102.0.1245.44";
+    version = "104.0.1293.54";
     revision = "1";
-    sha256 = "sha256:10r12xlkcnag5jdmnwpqsbkjx1ih1027l573vxmcxmvpmj6y4373";
+    sha256 = "sha256:1i5h0y9dx3dlks6qnz466axbhyvrc0wfxncfz0n62a32fdj0aswi";
   };
 }
