From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/data/misc/publicsuffix-list/default.nix
Date: Sat, 04 Sep 2021 11:47:22 +0000
Message-ID: <136680.patch.79688932812c@nixpkgs.nixlore.dev>
In-Reply-To: <136680@nixpkgs.nixlore.dev>
References: <136680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136680/commits/79688932812ccb2ba2ac523d699687c9b3a1f6e9
X-GitHub-Login: pkern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/misc/publicsuffix-list/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/data/misc/publicsuffix-list/default.nix b/pkgs/data/misc/publicsuffix-list/default.nix
index 3d48214bb90a..db74b74f22d9 100644
--- a/pkgs/data/misc/publicsuffix-list/default.nix
+++ b/pkgs/data/misc/publicsuffix-list/default.nix
@@ -8,7 +8,7 @@ in fetchFromGitHub {
   owner = "publicsuffix";
   repo = "list";
   rev = "2533d032871e1ef1f410fc0754b848d4587c8021";
-  hash = "sha256-Q8uIXM1CMu8dlWcVoL17M1XRGu3kG7Y7jpx0oHQh+2I=";
+  sha256 = "sha256-Q8uIXM1CMu8dlWcVoL17M1XRGu3kG7Y7jpx0oHQh+2I=";
 
   postFetch = ''
     tar xf $downloadedFile --strip=1
