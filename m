From: "heroku-miraheze" <61781343+heroku-miraheze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update all-packages.nix
Date: Tue, 23 Feb 2021 13:24:17 +0000
Message-ID: <114115.patch.3619a1dd4480@nixpkgs.nixlore.dev>
In-Reply-To: <114115@nixpkgs.nixlore.dev>
References: <114115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114115/commits/3619a1dd4480b58a6a1b32e1f6ea9687a1b79f1b
X-GitHub-Login: heroku-miraheze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 750af7e772fe..730dbf4a16cb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18018,6 +18018,8 @@ in
   mattermost-desktop = callPackage ../applications/networking/instant-messengers/mattermost-desktop { };
 
   mbtileserver = callPackage ../servers/mbtileserver { };
+  
+  trafficserver = callPackage ../servers/trafficserver { };
 
   mediatomb = callPackage ../servers/mediatomb { };
 
