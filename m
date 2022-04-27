From: "Jayesh Bhoot" <jayesh@bhoot.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] kmousetool: add githubId in maintainers-list
Date: Wed, 27 Apr 2022 10:18:29 +0000
Message-ID: <170594.patch.eedd897bdbe6@nixpkgs.nixlore.dev>
In-Reply-To: <170594@nixpkgs.nixlore.dev>
References: <170594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170594/commits/eedd897bdbe62f4017d306c1777813dac08adc3f
X-GitHub-Login: bhootd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should resolve an error thrown by ofborg
---
 maintainers/maintainer-list.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index f5061cbc382d..42b551f352cb 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -5608,6 +5608,7 @@
     name = "Jayesh Bhoot";
     email = "jayesh@bhoot.sh";
     github = "jayesh-bhoot";
+    githubId = 1915507;
   };
   jb55 = {
     email = "jb55@jb55.com";
