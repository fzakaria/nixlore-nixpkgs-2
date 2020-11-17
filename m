From: "DavHau" <hsngrmpf+github@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] pkgsStatic: comment on brotli disabled
Date: Tue, 17 Nov 2020 07:45:16 +0000
Message-ID: <104031.patch.241f38b76e42@nixpkgs.nixlore.dev>
In-Reply-To: <104031@nixpkgs.nixlore.dev>
References: <104031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104031/commits/241f38b76e4210d3584d495396afc95defeb5202
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/static.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/static.nix b/pkgs/top-level/static.nix
index dcbaf7e0548f..3cddcde603d8 100644
--- a/pkgs/top-level/static.nix
+++ b/pkgs/top-level/static.nix
@@ -100,6 +100,7 @@ in {
   };
 
   curl = super.curl.override {
+    # brotli doesn't build static (Mar. 2021)
     brotliSupport = false;
     # disable gss becuase of: undefined reference to `k5_bcmp'
     gssSupport = false;
