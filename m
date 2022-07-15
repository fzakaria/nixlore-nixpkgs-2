From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] formula: add mainProgram
Date: Fri, 15 Jul 2022 18:42:19 +0000
Message-ID: <181622.patch.0a0006a9d85c@nixpkgs.nixlore.dev>
In-Reply-To: <181622@nixpkgs.nixlore.dev>
References: <181622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181622/commits/0a0006a9d85c1d9e89268f9e69a559a63422ec8c
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/logic/formula/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/science/logic/formula/default.nix b/pkgs/applications/science/logic/formula/default.nix
index f366003914a2..5b39e9153192 100644
--- a/pkgs/applications/science/logic/formula/default.nix
+++ b/pkgs/applications/science/logic/formula/default.nix
@@ -31,5 +31,6 @@ buildDotnetModule rec {
     license = licenses.mspl;
     maintainers = with maintainers; [ siraben ];
     platforms = platforms.unix;
+    mainProgram = "formula";
   };
 }
