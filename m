From: "Aaron Andersen" <aaron@fosslib.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/logcheck: update user description
Date: Tue, 30 Nov 2021 18:20:08 +0000
Message-ID: <148043.patch.b8baeb49ebc3@nixpkgs.nixlore.dev>
In-Reply-To: <148043@nixpkgs.nixlore.dev>
References: <148043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148043/commits/b8baeb49ebc3011fb38e0b34306cb16728c9a00e
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/logging/logcheck.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/logging/logcheck.nix b/nixos/modules/services/logging/logcheck.nix
index c8738b734f9a..c2cc4f97a28c 100644
--- a/nixos/modules/services/logging/logcheck.nix
+++ b/nixos/modules/services/logging/logcheck.nix
@@ -121,7 +121,13 @@ in
         default = "logcheck";
         type = types.str;
         description = ''
-          Username for the logcheck user.
+          User account under which logcheck runs.
+
+          <note><para>
+          If left as the default value this user will automatically be created
+          on system activation, otherwise the sysadmin is responsible for
+          ensuring the user exists before the logcheck service starts.
+          </para></note>
         '';
       };
 
