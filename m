From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/applications/networking/n8n/default.nix
Date: Mon, 21 Mar 2022 07:02:21 +0000
Message-ID: <165066.patch.0ef8bc35d4b5@nixpkgs.nixlore.dev>
In-Reply-To: <165066@nixpkgs.nixlore.dev>
References: <165066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165066/commits/0ef8bc35d4b5fda2d483c84f0d3bc36763241f61
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/n8n/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/n8n/default.nix b/pkgs/applications/networking/n8n/default.nix
index b0865df31a41..72b4c7720480 100644
--- a/pkgs/applications/networking/n8n/default.nix
+++ b/pkgs/applications/networking/n8n/default.nix
@@ -19,7 +19,7 @@ nodePackages.n8n.override {
     maintainers = with maintainers; [ freezeboy k900 ];
     license = {
       fullName = "Sustainable Use License";
-      url = "https://github.com/n8n-io/n8n/blob/fa7b12c3a3e81b86c76b6490b0d6e4f81115ded8/LICENSE.md";
+      url = "https://github.com/n8n-io/n8n/blob/master/LICENSE.md";
       free = false;
       # only free to redistribute "for non-commercial purposes"
       redistributable = false;
