From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gmailctl: add comment why unstable is tracked
Date: Sun, 27 Mar 2022 17:18:15 +0000
Message-ID: <165976.patch.4a1b37d60106@nixpkgs.nixlore.dev>
In-Reply-To: <165976@nixpkgs.nixlore.dev>
References: <165976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165976/commits/4a1b37d60106d9328a3c856fc9116930744dbdae
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/gmailctl/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/networking/gmailctl/default.nix b/pkgs/applications/networking/gmailctl/default.nix
index 579b945ee37e..9fc1e25a92d7 100644
--- a/pkgs/applications/networking/gmailctl/default.nix
+++ b/pkgs/applications/networking/gmailctl/default.nix
@@ -6,6 +6,8 @@
 
 buildGoModule rec {
   pname = "gmailctl";
+  # on an unstable version because of https://github.com/mbrt/gmailctl/issues/232
+  # and https://github.com/mbrt/gmailctl/commit/484bb689866987580e0576165180ef06375a543f
   version = "unstable-2022-03-24";
 
   src = fetchFromGitHub {
