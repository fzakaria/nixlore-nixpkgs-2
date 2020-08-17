From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] meguca: remove enableParallelBuilding = true
Date: Mon, 17 Aug 2020 02:30:15 +0000
Message-ID: <95639.patch.1296516bcd8d@nixpkgs.nixlore.dev>
In-Reply-To: <95639@nixpkgs.nixlore.dev>
References: <95639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95639/commits/1296516bcd8d82e66c6b454001c65e0d3159dc46
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/meguca/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/servers/meguca/default.nix b/pkgs/servers/meguca/default.nix
index 226fecf8a96b..d3853fc9de1a 100644
--- a/pkgs/servers/meguca/default.nix
+++ b/pkgs/servers/meguca/default.nix
@@ -16,7 +16,6 @@ buildGoPackage {
     fetchSubmodules = true;
   };
 
-  enableParallelBuilding = true;
   nativeBuildInputs = [ pkgconfig cmake go-bindata ];
 
   buildInputs = [
