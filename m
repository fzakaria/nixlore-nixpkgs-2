From: "justinlime1999" <justinlime1999@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] maintainers: add justinlime
Date: Mon, 03 Jul 2023 19:25:06 +0000
Message-ID: <241334.patch.711ac4194626@nixpkgs.nixlore.dev>
In-Reply-To: <241334@nixpkgs.nixlore.dev>
References: <241334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241334/commits/711ac4194626aee1f4f94fc26c08fa535255cc3a
X-GitHub-Login: justinlime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/maxfetch/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/misc/maxfetch/default.nix b/pkgs/tools/misc/maxfetch/default.nix
index 42e7b2ac61d9..9b76d1a447c1 100644
--- a/pkgs/tools/misc/maxfetch/default.nix
+++ b/pkgs/tools/misc/maxfetch/default.nix
@@ -24,6 +24,7 @@ stdenv.mkDerivation {
     description = "A fetching program written in shell";
     homepage = "https://github.com/jobcmax/maxfetch";
     license = licenses.gpl2Only;
+    maintainers = with maintainers; [ justinlime ];
     platforms = platforms.linux;
   };
 }
