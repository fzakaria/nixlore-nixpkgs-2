From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] woodpecker-*: mark knownVulnerabilities CVE-2023-40034
Date: Thu, 05 Oct 2023 21:03:39 +0000
Message-ID: <259258.patch.e68d53e19392@nixpkgs.nixlore.dev>
In-Reply-To: <259258@nixpkgs.nixlore.dev>
References: <259258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259258/commits/e68d53e193927ee119e80d03fbb9334236e8d96d
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/continuous-integration/woodpecker/common.nix         | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/tools/continuous-integration/woodpecker/common.nix b/pkgs/development/tools/continuous-integration/woodpecker/common.nix
index eec37c515f75..102da03cdc67 100644
--- a/pkgs/development/tools/continuous-integration/woodpecker/common.nix
+++ b/pkgs/development/tools/continuous-integration/woodpecker/common.nix
@@ -32,5 +32,8 @@ in
     homepage = "https://woodpecker-ci.org/";
     license = licenses.asl20;
     maintainers = with maintainers; [ ambroisie techknowlogick ];
+    knownVulnerabilities = [
+      "CVE-2023-40034"
+    ];
   };
 }
