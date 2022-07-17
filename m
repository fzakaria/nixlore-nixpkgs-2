From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go_1_19: init at 1.19
Date: Sun, 17 Jul 2022 03:50:59 +0000
Message-ID: <181797.c1186389738@nixpkgs.nixlore.dev>
In-Reply-To: <181797@nixpkgs.nixlore.dev>
References: <181797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181797#issuecomment-1186389738
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`creds-test.patch` was upstreamed.

```diff 
 stdenv.mkDerivation rec {
   pname = "go";
-  version = "1.18.4";
+  version = "1.19rc2";
 
   src = fetchurl {
     url = "https://go.dev/dl/go${version}.src.tar.gz";
-    sha256 = "sha256-RSWqaw487LV4RfQGCnB1qvyat1K7e2tM+KIS1DB44eQ=";
+    sha256 = "sha256-xo1wGaaguYUq4Oltfn3rdySSojJy/W0Tr+BbQMkS5Rs=";
   };
 
   strictDeps = true;
@@ -176,11 +176,10 @@
     ./remove-tools-1.11.patch
     ./ssl-cert-file-1.16.patch
     ./remove-test-pie-1.15.patch
-    ./creds-test.patch
     ./skip-chown-tests-1.16.patch
     ./skip-external-network-tests-1.16.patch
     ./skip-nohup-tests.patch
-    ./skip-cgo-tests-1.15.patch
+    ./skip-cgo-tests-1.19.patch
     ./go_no_vendor_checks-1.16.patch
   ];
 

```
