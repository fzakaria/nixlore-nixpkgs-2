From: "michaelmouf" <99981438+michaelmouf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix typo in compareLists docstring
Date: Mon, 30 May 2022 10:17:35 +0000
Message-ID: <175455.patch.b1aa4a7f2564@nixpkgs.nixlore.dev>
In-Reply-To: <175455@nixpkgs.nixlore.dev>
References: <175455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175455/commits/b1aa4a7f2564156aaa256514f3498758bcbab7da
X-GitHub-Login: mikaelibrahim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/lists.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/lists.nix b/lib/lists.nix
index a030280c8dcc..36056e18065e 100644
--- a/lib/lists.nix
+++ b/lib/lists.nix
@@ -507,7 +507,7 @@ rec {
        compareLists compare [ "a" ] []
        => 1
        compareLists compare [ "a" "b" ] [ "a" "c" ]
-       => 1
+       => -1
   */
   compareLists = cmp: a: b:
     if a == []
