From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] h3: add marsam to maintainers
Date: Sun, 05 Mar 2023 02:10:27 +0000
Message-ID: <219620.patch.908a8f3e4ef0@nixpkgs.nixlore.dev>
In-Reply-To: <219620@nixpkgs.nixlore.dev>
References: <219620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219620/commits/908a8f3e4ef0dd9a5905bca06c3e6b3fd2b61757
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/misc/h3/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/misc/h3/default.nix b/pkgs/development/misc/h3/default.nix
index 279375441865..13c8f8d0424e 100644
--- a/pkgs/development/misc/h3/default.nix
+++ b/pkgs/development/misc/h3/default.nix
@@ -36,7 +36,7 @@ let
         license = licenses.asl20;
         changelog = "https://github.com/uber/h3/raw/v${version}/CHANGELOG.md";
         platforms = platforms.all;
-        maintainers = [ maintainers.kalbasit ];
+        maintainers = with maintainers; [ kalbasit marsam ];
       };
     };
 in
