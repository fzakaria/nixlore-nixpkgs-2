From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ipython: Add to top-level
Date: Tue, 24 Jan 2023 11:38:49 +0000
Message-ID: <212414.patch.047068462d38@nixpkgs.nixlore.dev>
In-Reply-To: <212414@nixpkgs.nixlore.dev>
References: <212414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212414/commits/047068462d381c84a2f18c4fed089f9781b68e70
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d38e73927d10..11469cd2810e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4867,6 +4867,8 @@ with pkgs;
 
   iotools = callPackage ../tools/misc/iotools { };
 
+  ipython = with python3Packages; toPythonApplication ipython;
+
   irpf = callPackage ../applications/finance/irpf { };
 
   jellycli = callPackage ../applications/audio/jellycli { };
