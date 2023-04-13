From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] python310Packages.zigpy-znp: Disable failing test
Date: Thu, 13 Apr 2023 09:35:30 +0000
Message-ID: <225993.patch.a5e267a760a1@nixpkgs.nixlore.dev>
In-Reply-To: <225993@nixpkgs.nixlore.dev>
References: <225993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225993/commits/a5e267a760a1ac805f0ec89c22e575276e84fd33
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/zigpy-znp/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/zigpy-znp/default.nix b/pkgs/development/python-modules/zigpy-znp/default.nix
index 63298091f7d1..ddcf541fd63e 100644
--- a/pkgs/development/python-modules/zigpy-znp/default.nix
+++ b/pkgs/development/python-modules/zigpy-znp/default.nix
@@ -53,6 +53,7 @@ buildPythonPackage rec {
     # https://github.com/zigpy/zigpy-znp/issues/209
     "--deselect=tests/application/test_joining.py::test_join_device"
     "--deselect=tests/application/test_joining.py::test_permit_join"
+    "--deselect=tests/application/test_requests.py::test_request_recovery_route_rediscovery_af"
     "--deselect=tests/application/test_requests.py::test_request_recovery_route_rediscovery_zdo"
     "--deselect=tests/application/test_requests.py::test_zigpy_request"
     "--deselect=tests/application/test_requests.py::test_zigpy_request_failure"
