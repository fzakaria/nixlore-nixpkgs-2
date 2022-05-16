From: "Johannes Schleifenbaum" <johannes@js-webcoding.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tests/mjolnir: set enable_registration_without_verification for matrix-synapse
Date: Mon, 16 May 2022 08:32:55 +0000
Message-ID: <173239.patch.050e0aa6de82@nixpkgs.nixlore.dev>
In-Reply-To: <173239@nixpkgs.nixlore.dev>
References: <173239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173239/commits/050e0aa6de82ca773bb763ad5715f38202ae3a22
X-GitHub-Login: jojosch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/matrix/mjolnir.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/tests/matrix/mjolnir.nix b/nixos/tests/matrix/mjolnir.nix
index 54094ab9d611..b7ba02cfafdd 100644
--- a/nixos/tests/matrix/mjolnir.nix
+++ b/nixos/tests/matrix/mjolnir.nix
@@ -44,6 +44,7 @@ import ../make-test-python.nix (
             tls_private_key_path = "${key}";
             enable_registration = true;
             registration_shared_secret = "supersecret-registration";
+            enable_registration_without_verification = true;
 
             listeners = [ {
               # The default but tls=false
