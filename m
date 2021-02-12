From: =?utf-8?q?Dani=C3=ABl_de_Kok?= <me@danieldk.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doc: fix syntax error in BLAS/LAPACK overlay example
Date: Fri, 12 Feb 2021 09:40:01 +0000
Message-ID: <112876.patch.933c2425d9e0@nixpkgs.nixlore.dev>
In-Reply-To: <112876@nixpkgs.nixlore.dev>
References: <112876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112876/commits/933c2425d9e0bfa58aec5f3d4024120002ba7d5b
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Attribute-values pairs were not properly terminated by a semicolon.
---
 doc/using/overlays.xml | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/doc/using/overlays.xml b/doc/using/overlays.xml
index 9ffbb4edd989..8bda235d43d8 100644
--- a/doc/using/overlays.xml
+++ b/doc/using/overlays.xml
@@ -236,10 +236,11 @@ self: super:
 {
   blas = super.blas.override {
     blasProvider = self.mkl;
-  }
+  };
+
   lapack = super.lapack.override {
     lapackProvider = self.mkl;
-  }
+  };
 }
 </programlisting>
      <para>
