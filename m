From: "Connor Baker" <connor.baker@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] team-list: add connorbaker to cuda team
Date: Tue, 09 May 2023 04:14:46 +0000
Message-ID: <230805.patch.d86acdf9f3c4@nixpkgs.nixlore.dev>
In-Reply-To: <230805@nixpkgs.nixlore.dev>
References: <230805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230805/commits/d86acdf9f3c4aefa6ab90c363d58b2e9a3f5b53f
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/team-list.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 9a6e32e8e2f8..58c940af97b2 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -151,6 +151,7 @@ with lib.maintainers; {
 
   cuda = {
     members = [
+      connorbaker
       SomeoneSerge
     ];
     scope = "Maintain CUDA-enabled packages";
