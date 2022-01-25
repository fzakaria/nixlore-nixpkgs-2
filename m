From: "Philipp Woelfel" <philipp.woelfel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update pkgs/applications/misc/pdfstudio/default.nix
Date: Tue, 25 Jan 2022 00:06:37 +0000
Message-ID: <156635.patch.52a873dd0437@nixpkgs.nixlore.dev>
In-Reply-To: <156635@nixpkgs.nixlore.dev>
References: <156635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156635/commits/52a873dd0437fd11fe099a855c1249751b56dd39
X-GitHub-Login: PhilippWoelfel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Patrick Hilhorst <git@hilhorst.be>
---
 pkgs/applications/misc/pdfstudio/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/pdfstudio/default.nix b/pkgs/applications/misc/pdfstudio/default.nix
index 4333a2b8c682..6cfa148e2d88 100644
--- a/pkgs/applications/misc/pdfstudio/default.nix
+++ b/pkgs/applications/misc/pdfstudio/default.nix
@@ -21,7 +21,7 @@ in
       libgccjit #for libstdc++.so.6 and libgomp.so.1
     ];
     src = fetchurl {
-      url = makeurl { pname = pname; year = year; version = version; };
+      url = makeurl { inherit pname year version; };
       sha256 = "1188ll2qz58rr2slavqxisbz4q3fdzidpasb1p33926z0ym3rk45";
     };
   };
