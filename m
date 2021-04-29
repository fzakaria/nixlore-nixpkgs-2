From: "Patrick Hilhorst" <git@hilhorst.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] maintainers/teams: add vcunat to gcc
Date: Thu, 29 Apr 2021 08:07:43 +0000
Message-ID: <121135.patch.f2e5fa469c6f@nixpkgs.nixlore.dev>
In-Reply-To: <121135@nixpkgs.nixlore.dev>
References: <121135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121135/commits/f2e5fa469c6fded72b336b9a611ea64a0e257097
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/team-list.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 86bc0e69ed54..eb2199f13f5e 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -81,6 +81,7 @@ with lib.maintainers; {
   gcc = {
     members = [
       synthetica
+      vcunat
     ];
     scope = "Maitain GCC (GNU Compiler Collection) compilers";
   };
