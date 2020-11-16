From: "David Anderson" <dave@natulte.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tailscale: 1.2.6 -> 1.2.7
Date: Mon, 16 Nov 2020 22:38:15 +0000
Message-ID: <104004.patch.94daf5eb7bb6@nixpkgs.nixlore.dev>
In-Reply-To: <104004@nixpkgs.nixlore.dev>
References: <104004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104004/commits/94daf5eb7bb68b8a84d87e99f8d16baa024627d7
X-GitHub-Login: danderson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/tailscale/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/tailscale/default.nix b/pkgs/servers/tailscale/default.nix
index 353ac4d5d882..edb99587b8bd 100644
--- a/pkgs/servers/tailscale/default.nix
+++ b/pkgs/servers/tailscale/default.nix
@@ -2,14 +2,14 @@
 
 buildGoModule rec {
   pname = "tailscale";
-  version = "1.2.6";
-  tagHash = "0423683af6500dacbbc0194cb97eedaa312a34f2"; # from `git rev-parse v1.2.6`
+  version = "1.2.7";
+  tagHash = "05169d3cebf489d88de23b85fca51ef810a06d9e"; # from `git rev-parse v1.2.7`
 
   src = fetchFromGitHub {
     owner = "tailscale";
     repo = "tailscale";
     rev = "v${version}";
-    sha256 = "0p2ygv2vwpjq6yhhaxis8j9gxkv0qcx0byxlf0vbmy9xqb03cs87";
+    sha256 = "0acfyvqnf8b5rl5nl130qkacl4mh06xl0d6nwnclhwwr6bgbfphi";
   };
 
   nativeBuildInputs = [ makeWrapper ];
