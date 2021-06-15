From: =?utf-8?q?Robert_Sch=C3=BCtz?= <dev@schuetz-co.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] home-assistant: test azure_event_hub component
Date: Tue, 15 Jun 2021 16:52:09 +0000
Message-ID: <126972.patch.cf6659dab60f@nixpkgs.nixlore.dev>
In-Reply-To: <126972@nixpkgs.nixlore.dev>
References: <126972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126972/commits/cf6659dab60ff9a8c67be1a40c386c43f1f7fa63
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
index 0892859dd5fd..608b7254071c 100644
--- a/pkgs/servers/home-assistant/default.nix
+++ b/pkgs/servers/home-assistant/default.nix
@@ -304,6 +304,7 @@ in with py.pkgs; buildPythonApplication rec {
     "awair"
     "aws"
     "axis"
+    "azure_event_hub"
     "bayesian"
     "binary_sensor"
     "blackbird"
