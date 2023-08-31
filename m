From: "Valter Nazianzeno" <manipuladordedados@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] Fix
Date: Thu, 31 Aug 2023 19:52:06 +0000
Message-ID: <252630.patch.cf9a30d63c32@nixpkgs.nixlore.dev>
In-Reply-To: <252630@nixpkgs.nixlore.dev>
References: <252630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252630/commits/cf9a30d63c328a2fc1d76f73a9f470dcd3cb385b
X-GitHub-Login: manipuladordedados
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix                  | 2 +-
 pkgs/development/interpreters/emilua/default.nix | 3 ++-
 2 files changed, 3 insertions(+), 2 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 06feeae2571bd..3012623b3ddbc 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -10490,7 +10490,7 @@
     github = "manipuladordedados";
     githubId = 1189862;
     name = "Valter Nazianzeno";
-  };  
+  };
   manojkarthick = {
     email = "smanojkarthick@gmail.com";
     github = "manojkarthick";
diff --git a/pkgs/development/interpreters/emilua/default.nix b/pkgs/development/interpreters/emilua/default.nix
index 7533262d9fb76..49d3d473edb06 100644
--- a/pkgs/development/interpreters/emilua/default.nix
+++ b/pkgs/development/interpreters/emilua/default.nix
@@ -110,4 +110,5 @@ stdenv.mkDerivation rec {
     license = licenses.boost;
     maintainers = with maintainers; [ manipuladordedados ];
     platforms = platforms.linux;
-  };
\ No newline at end of file
+  };
+}
\ No newline at end of file
