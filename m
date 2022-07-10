From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python310Packages.panflute: remove whitespace
Date: Sun, 10 Jul 2022 00:08:59 +0000
Message-ID: <180905.patch.90514b78654a@nixpkgs.nixlore.dev>
In-Reply-To: <180905@nixpkgs.nixlore.dev>
References: <180905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180905/commits/90514b78654ae4706355884ef0f5782cb1943d69
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/panflute/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/panflute/default.nix b/pkgs/development/python-modules/panflute/default.nix
index 4e91756e647e..610c63aeacd5 100644
--- a/pkgs/development/python-modules/panflute/default.nix
+++ b/pkgs/development/python-modules/panflute/default.nix
@@ -12,7 +12,7 @@ buildPythonPackage rec{
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
- 
+
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-7xHcWVoZh51PlonvmoOCBKJGNMpjT7z8jkoO1B65EqE=";
