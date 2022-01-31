From: "Bruno Bzeznik" <Bruno.Bzeznik@imag.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Update pkgs/development/python-modules/asf-search/default.nix
Date: Mon, 31 Jan 2022 10:48:29 +0000
Message-ID: <157504.patch.d44e826f05a6@nixpkgs.nixlore.dev>
In-Reply-To: <157504@nixpkgs.nixlore.dev>
References: <157504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157504/commits/d44e826f05a68333c20a8db91bccab3ed21df7ef
X-GitHub-Login: bzizou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/development/python-modules/asf-search/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/asf-search/default.nix b/pkgs/development/python-modules/asf-search/default.nix
index 24173bd790da..b868b5f13628 100644
--- a/pkgs/development/python-modules/asf-search/default.nix
+++ b/pkgs/development/python-modules/asf-search/default.nix
@@ -11,6 +11,8 @@ buildPythonPackage rec {
     sha256 = "1jzah2l1db1p2mv59w9qf0x3a9hk6s5rzy0jnp2smsddvyxfwcyn";
   };
 
+  propagatedBuildInputs = [ pytz shapely importlib-metadata requests python-dateutil ];
+
   doCheck = false;
 
   pythonImportsCheck = [ "asf_search" ];
