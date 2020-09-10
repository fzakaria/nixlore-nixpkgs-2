From: "Vladimir Che" <58270982+vlche@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update cmake62.nix
Date: Thu, 10 Sep 2020 18:00:22 +0000
Message-ID: <97683.patch.25a0138dede3@nixpkgs.nixlore.dev>
In-Reply-To: <97683@nixpkgs.nixlore.dev>
References: <97683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97683/commits/25a0138dede31e2278304b9549fc435a8294f27e
X-GitHub-Login: vlche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

foundationdb: fix incorrect maintainer
---
 pkgs/servers/foundationdb/cmake62.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/foundationdb/cmake62.nix b/pkgs/servers/foundationdb/cmake62.nix
index 5b7c23e29fb6..80146694e623 100644
--- a/pkgs/servers/foundationdb/cmake62.nix
+++ b/pkgs/servers/foundationdb/cmake62.nix
@@ -124,7 +124,7 @@ let
           homepage    = https://www.foundationdb.org;
           license     = licenses.asl20;
           platforms   = [ "x86_64-linux" ];
-          maintainers = with maintainers; [ vlche ];
+          maintainers = with maintainers; [ thoughtpolice ];
        };
     };
 in makeFdb
