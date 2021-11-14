From: "midchildan" <git@midchildan.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nodePackages: update
Date: Sun, 14 Nov 2021 09:52:31 +0000
Message-ID: <145887.patch.811fee2d6401@nixpkgs.nixlore.dev>
In-Reply-To: <145887@nixpkgs.nixlore.dev>
References: <145887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145887/commits/811fee2d6401a34bfd7d8c3b35ad9f643bd00b18
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../node-packages/node-packages.nix           | 1333 ++++++-----------
 1 file changed, 490 insertions(+), 843 deletions(-)

diff --git a/pkgs/development/node-packages/node-packages.nix b/pkgs/development/node-packages/node-packages.nix
index d3ebbad6d341..368ff2647358 100644
--- a/pkgs/development/node-packages/node-packages.nix
+++ b/pkgs/development/node-packages/node-packages.nix
@@ -3073,24 +3073,6 @@ let
         sha512 = "wYn6r8zVZyQJ6rQaALBEln5B1pzxb9shV5Ef97kTvn6yVGrqyXVnDqnU24MXnFubR+rZjBY9NWuxX3FB2sTsjg==";
       };
     };
-    "@grpc/grpc-js-1.3.7" = {
-      name = "_at_grpc_slash_grpc-js";
-      packageName = "@grpc/grpc-js";
-      version = "1.3.7";
-      src = fetchurl {
-        url = "https://registry.npmjs.org/@grpc/grpc-js/-/grpc-js-1.3.7.tgz";
-        sha512 = "CKQVuwuSPh40tgOkR7c0ZisxYRiN05PcKPW72mQL5y++qd7CwBRoaJZvU5xfXnCJDFBmS3qZGQ71Frx6Ofo2XA==";
-      };
-    };
-    "@grpc/grpc-js-1.4.2" = {
-      name = "_at_grpc_slash_grpc-js";
-      packageName = "@grpc/grpc-js";
-      version = "1.4.2";
-      src = fetchurl {
-        url = "https://registry.npmjs.org/@grpc/grpc-js/-/grpc-js-1.4.2.tgz";
-        sha512 = "aUN6oGk9un8rfYWz73nQgFxPCYJQYd8LpIGguZHBsNduBMyqG6EWANrsVBuTG+nl/l4dKb3x+qi1l9+oxDxqGg==";
-      };
-    };
     "@grpc/grpc-js-1.4.4" = {
       name = "_at_grpc_slash_grpc-js";
       packageName = "@grpc/grpc-js";
@@ -3100,24 +3082,6 @@ let
         sha512 = "a6222b7Dl6fIlMgzVl7e+NiRoLiZFbpcwvBH2Oli56Bn7W4/3Ld+86hK4ffPn5rx2DlDidmIcvIJiOQXyhv9gA==";
       };
     };
-    "@grpc/proto-loader-0.6.4" = {
-      name = "_at_grpc_slash_proto-loader";
-      packageName = "@grpc/proto-loader";
-      version = "0.6.4";
-      src = fetchurl {
-        url = "https://registry.npmjs.org/@grpc/proto-loader/-/proto-loader-0.6.4.tgz";
-        sha512 = "7xvDvW/vJEcmLUltCUGOgWRPM8Oofv0eCFSVMuKqaqWJaXSzmB+m9hiyqe34QofAl4WAzIKUZZlinIF9FOHyTQ==";
-      };
-    };
-    "@grpc/proto-loader-0.6.5" = {
-      name = "_at_grpc_slash_proto-loader";
-      packageName = "@grpc/proto-loader";
-      version = "0.6.5";
-      src = fetchurl {
-        url = "https://registry.npmjs.org/@grpc/proto-loader/-/proto-loader-0.6.5.tgz";
-        sha512 = "GZdzyVQI1Bln/kCzIYgTKu+rQJ5dno0gVrfmLe4jqQu7T2e7svSwJzpCBqVU5hhBSJP3peuPjOMWsj5GR61YmQ==";
-      };
-    };
     "@grpc/proto-loader-0.6.6" = {
       name = "_at_grpc_slash_proto-loader";
       packageName = "@grpc/proto-loader";
@@ -5089,328 +5053,328 @@ let
         sha512 = "a/szuMQV0Quy0/M7kKdglcbRSoorleyyOwbTNNJ32O+RBN766wbQlMTvdimImTmwYWGr+NJOni1EcC242WlRcA==";
       };
     };
-    "@ot-builder/bin-composite-types-1.3.0" = {
+    "@ot-builder/bin-composite-types-1.3.1" = {
       name = "_at_ot-builder_slash_bin-composite-types";
       packageName = "@ot-builder/bin-composite-types";
-      version = "1.3.0";
+      version = "1.3.1";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@ot-builder/bin-composite-types/-/bin-composite-types-1.3.0.tgz";
-        sha512 = "GWjLQGjwCzWyFjeTRsY4nrw7odSA23j/jDB6rTYiFPd2XQ+TDTtsYGAWBWP30llE9Et07bjBHQAYfpJmRcnNYg==";
+        url = "https://registry.npmjs.org/@ot-builder/bin-composite-types/-/bin-composite-types-1.3.1.tgz";
+        sha512 = "ienMPhQZNLqHmdriCS+vilh/6eRMGMMqrqsjjrI09MxftNPKmVoIv3nzEHgJE6fIMluX8c+cNfUuaWZaaqpiYg==";
       };
     };
-    "@ot-builder/bin-util-1.3.0" = {
+    "@ot-builder/bin-util-1.3.1" = {
       name = "_at_ot-builder_slash_bin-util";
       packageName = "@ot-builder/bin-util";
-      version = "1.3.0";
+      version = "1.3.1";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@ot-builder/bin-util/-/bin-util-1.3.0.tgz";
-        sha512 = "y4kBgfAZfjeOU8rxnCvnlpjoVdydzjvo+PCnY+KaQ5h+naSDUHfvHdQfg6TALW2iyK2VbXYT013SAU4EK/nwng==";
+        url = "https://registry.npmjs.org/@ot-builder/bin-util/-/bin-util-1.3.1.tgz";
+        sha512 = "HbHBWypPP+bUuCn/JUwmRDizRB8Q+AgW7+QKhBx8MfASR3OLCXDLFSwjW+uI95XkDEimryb4DmQ6AXRS1VtTtQ==";
       };
     };
-    "@ot-builder/cli-help-shower-1.3.0" = {
+    "@ot-builder/cli-help-shower-1.3.1" = {
       name = "_at_ot-builder_slash_cli-help-shower";
       packageName = "@ot-builder/cli-help-shower";
-      version = "1.3.0";
+      version = "1.3.1";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@ot-builder/cli-help-shower/-/cli-help-shower-1.3.0.tgz";
-        sha512 = "t67lnwK1muzmcsj9ytG9xvYsRhnnomfJU8VPh4Mm9N1bjUAmdfkV/PWKrHtXebCpm2bDc+5L/D+fgA0EZ5qgtg==";
+        url = "https://registry.npmjs.org/@ot-builder/cli-help-shower/-/cli-help-shower-1.3.1.tgz";
+        sha512 = "PO40RTulmPRHwNigxDszJURSC+gMWeV9F2EuRNSmdnoFxCmZgFgKla7waGawIMaUWAFxMfM54R2uyQgkdOt9SQ==";
       };
     };
-    "@ot-builder/cli-proc-1.3.0" = {
+    "@ot-builder/cli-proc-1.3.1" = {
       name = "_at_ot-builder_slash_cli-proc";
       packageName = "@ot-builder/cli-proc";
-      version = "1.3.0";
+      version = "1.3.1";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@ot-builder/cli-proc/-/cli-proc-1.3.0.tgz";
-        sha512 = "205Vn44R2qQrloAuA4YvrdYMIBxxk/PHRFQICnzP+fyOI01B3yPFUQpKfCNX6l+BzbEfDXJNN6Z/d6WqQuGrJw==";
+        url = "https://registry.npmjs.org/@ot-builder/cli-proc/-/cli-proc-1.3.1.tgz";
+        sha512 = "FbffCJpLKFJ/f7vhs0vW85/fMO4j+tI13zv+vFf92udIZCPBxzacWU65HVdD+8BGjoDdKkGFCujRnx80BONVvg==";
       };
     };
-    "@ot-builder/cli-shared-1.3.0" = {
+    "@ot-builder/cli-shared-1.3.1" = {
       name = "_at_ot-builder_slash_cli-shared";
       packageName = "@ot-builder/cli-shared";
-      version = "1.3.0";
+      version = "1.3.1";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@ot-builder/cli-shared/-/cli-shared-1.3.0.tgz";
-        sha512 = "pW26ckQ2KngS56uyNjQ9rUYUP0shKzFXu/8JqdlmgxSXbs5M9RTWEHKUIHN/QkDCj7hebmKkDxhqlDFJJWFI+A==";
+        url = "https://registry.npmjs.org/@ot-builder/cli-shared/-/cli-shared-1.3.1.tgz";
+        sha512 = "BCbTyVlWkvRML0PqseA9RRlBl5mCKDMr51k6F4d10LZXRdMi3KobtiHTYh9R+dN63KhyooSrfi810RJYau7bBg==";
       };
     };
-    "@ot-builder/common-impl-1.3.0" = {
+    "@ot-builder/common-impl-1.3.1" = {
       name = "_at_ot-builder_slash_common-impl";
       packageName = "@ot-builder/common-impl";
-      version = "1.3.0";
+      version = "1.3.1";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@ot-builder/common-impl/-/common-impl-1.3.0.tgz";
-        sha512 = "Io96P5AyVF2T44buNevoHDdu0zhGr/buFyKaPBYZ37RdUtTF8B5f7k74I07LWqi9wa0npE3qXQ9GXz3aMrO0IA==";
+        url = "https://registry.npmjs.org/@ot-builder/common-impl/-/common-impl-1.3.1.tgz";
+        sha512 = "COHVcH3naONXd5SeSUgpo58k03Y4W+aEo6VKt36kVFfVOkhnR9htOc7HUy7+UBk0MhRQ9/WSA5BmLC+ZkFRDYw==";
       };
     };
-    "@ot-builder/errors-1.3.0" = {
+    "@ot-builder/errors-1.3.1" = {
       name = "_at_ot-builder_slash_errors";
       packageName = "@ot-builder/errors";
-      version = "1.3.0";
+      version = "1.3.1";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@ot-builder/errors/-/errors-1.3.0.tgz";
-        sha512 = "pUtbx4ut02Qpy+W3uLblLvZQDH+kZw+i0/IjKyWxSRuzhPrqvV0VjxOoiQFrcDltHg5m2aUsEZFwepiqP7CkJA==";
+        url = "https://registry.npmjs.org/@ot-builder/errors/-/errors-1.3.1.tgz";
+        sha512 = "NVbpMCFrKLOAIMdk6fIsqHhHCrP8o54HOJd0dnpGmydhDXRns+ju8y28dKctnhqgbwBOaVJnRsqhzvgUX2OyFA==";
       };
     };
-    "@ot-builder/io-bin-cff-1.3.0" = {
+    "@ot-builder/io-bin-cff-1.3.1" = {
       name = "_at_ot-builder_slash_io-bin-cff";
       packageName = "@ot-builder/io-bin-cff";
-      version = "1.3.0";
+      version = "1.3.1";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@ot-builder/io-bin-cff/-/io-bin-cff-1.3.0.tgz";
-        sha512 = "DvZYigOGZJLnVdO6qJTgCUiInBf1BRspWACWwVNGPCmdbgW5TUR4IQtibV374y8sJp/4AHxORqUefFn6PhG1/A==";
+        url = "https://registry.npmjs.org/@ot-builder/io-bin-cff/-/io-bin-cff-1.3.1.tgz";
+        sha512 = "BHyDiQsBPQzF4AzK1spyHM/Jaw7OnI2UPEK6N+2ah7I5HcJO8TWq6MbNSFnnKgjdw6Iiz/sSXZgPYy7cVNLRYA==";
       };
     };
-    "@ot-builder/io-bin-encoding-1.3.0" = {
+    "@ot-builder/io-bin-encoding-1.3.1" = {
       name = "_at_ot-builder_slash_io-bin-encoding";
       packageName = "@ot-builder/io-bin-encoding";
-      version = "1.3.0";
+      version = "1.3.1";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@ot-builder/io-bin-encoding/-/io-bin-encoding-1.3.0.tgz";
-        sha512 = "0xbnGCtCU7kW20bMA01e1fm0/f4mXsiORHvGd9MtYXxfVfOSqa7s/KFaG7GcjzqNmMAAXHjtrRy0sh8g7bo5CQ==";
+        url = "https://registry.npmjs.org/@ot-builder/io-bin-encoding/-/io-bin-encoding-1.3.1.tgz";
+        sha512 = "SPXxoPNE/wMcCK/ktY42bvksrBFTwbrDokydFs7m7RdEwn9fdhF0jYV/HSwwbTfrKdnr8SMeEPTHCx/1fRuivQ==";
       };
     };
-    "@ot-builder/io-bin-ext-private-1.3.0" = {
+    "@ot-builder/io-bin-ext-private-1.3.1" = {
       name = "_at_ot-builder_slash_io-bin-ext-private";
       packageName = "@ot-builder/io-bin-ext-private";
-      version = "1.3.0";
+      version = "1.3.1";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@ot-builder/io-bin-ext-private/-/io-bin-ext-private-1.3.0.tgz";
-        sha512 = "CQHIr0d4fczqvDPJRJkl5tnjKXmj7iktcxBnZTiF8plbFtLjmswv8EZnwyP04BhT3ZgpVZNDANBFb13mO3Sd4g==";
+        url = "https://registry.npmjs.org/@ot-builder/io-bin-ext-private/-/io-bin-ext-private-1.3.1.tgz";
+        sha512 = "fMcJbWRBe+ms7ED/6zjQZAVEcRREx88EHBUQsvzV02ydL0iUHWdy0uB7GpzcjqP1JWIPmC3Kk5leYjqgy/X4VQ==";
       };
     };
-    "@ot-builder/io-bin-font-1.3.0" = {
+    "@ot-builder/io-bin-font-1.3.1" = {
       name = "_at_ot-builder_slash_io-bin-font";
       packageName = "@ot-builder/io-bin-font";
-      version = "1.3.0";
+      version = "1.3.1";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@ot-builder/io-bin-font/-/io-bin-font-1.3.0.tgz";
-        sha512 = "H8g2kmk0rNTOKQSXbQraOPUxt21Cxjs2uDL+oioth6YpxTOTlL67rOUcx1k32VyaVv/9buLGe0AD/S6qxzrl4g==";
+        url = "https://registry.npmjs.org/@ot-builder/io-bin-font/-/io-bin-font-1.3.1.tgz";
+        sha512 = "3u8bQDw7yvywBhkrtnnUXzPqSo/wLmifJxg+AKomifKEws4aTmlrslDrpg8B8Vip2wPmY/ta6qsu6QywSTjgEQ==";
       };
     };
-    "@ot-builder/io-bin-glyph-store-1.3.0" = {
+    "@ot-builder/io-bin-glyph-store-1.3.1" = {
       name = "_at_ot-builder_slash_io-bin-glyph-store";
       packageName = "@ot-builder/io-bin-glyph-store";
-      version = "1.3.0";
+      version = "1.3.1";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@ot-builder/io-bin-glyph-store/-/io-bin-glyph-store-1.3.0.tgz";
-        sha512 = "ni127weqUSy2f20V5d21XMNBAavW1ioOwIWRVSVrHQnO4YA+X+SxWy6b48MLa1BlvfQ1vJV0NIvBZ+2jD0PQig==";
+        url = "https://registry.npmjs.org/@ot-builder/io-bin-glyph-store/-/io-bin-glyph-store-1.3.1.tgz";
+        sha512 = "oO86B63BhkF2CCbIAroUxhyKdeeQiH4Q+BQH74Z9WxK0nMlpM/OhqzAqAhlNUzzwYpqa05fJgigqNCXyQncJbg==";
       };
     };
-    "@ot-builder/io-bin-layout-1.3.0" = {
+    "@ot-builder/io-bin-layout-1.3.1" = {
       name = "_at_ot-builder_slash_io-bin-layout";
       packageName = "@ot-builder/io-bin-layout";
-      version = "1.3.0";
+      version = "1.3.1";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@ot-builder/io-bin-layout/-/io-bin-layout-1.3.0.tgz";
-        sha512 = "lrBlkmaOretCG1zQarLNW9Us8tZ2L1RI2DPYW5oidRzbGRV7NxhScgUGCbPi+AWYCX+2paCiiy/6XLARsq2XCA==";
+        url = "https://registry.npmjs.org/@ot-builder/io-bin-layout/-/io-bin-layout-1.3.1.tgz";
+        sha512 = "BGThzzwMMBi0XwV0Tw97JxKyglsm9KEoY05T0L4RYmtqNxHi5K+BWBrqScspmBVq7ai+pHCiMvh+JlP3Tfq/oA==";
       };
     };
-    "@ot-builder/io-bin-metadata-1.3.0" = {
+    "@ot-builder/io-bin-metadata-1.3.1" = {
       name = "_at_ot-builder_slash_io-bin-metadata";
       packageName = "@ot-builder/io-bin-metadata";
-      version = "1.3.0";
+      version = "1.3.1";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@ot-builder/io-bin-metadata/-/io-bin-metadata-1.3.0.tgz";
-        sha512 = "KLQdLISXLB5RzVZJYS7Qp9B3IQkGkjAXvgLD+A8ekfuG+0oc/D2ss9QAeCoikOTJ/g86WODZpIRdP8pAgTj9LA==";
+        url = "https://registry.npmjs.org/@ot-builder/io-bin-metadata/-/io-bin-metadata-1.3.1.tgz";
+        sha512 = "hrBDfxXu6oBWvhgXqiomHwjsr+X0BYB+WqT/W5LxntdUpheGFEU/UXYlMHAidZRg7++KjjkU0q2vRqKiUe+7wg==";
       };
     };
-    "@ot-builder/io-bin-metric-1.3.0" = {
+    "@ot-builder/io-bin-metric-1.3.1" = {
       name = "_at_ot-builder_slash_io-bin-metric";
       packageName = "@ot-builder/io-bin-metric";
-      version = "1.3.0";
+      version = "1.3.1";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@ot-builder/io-bin-metric/-/io-bin-metric-1.3.0.tgz";
-        sha512 = "/t85ePUtsud1eUAwNbT5rEaB3vnOseTgTxmYTkFu/WNPJYhSLAtPi4K3SP6vLwALlNlVRMXiNIcaETDsIaNt3g==";
+        url = "https://registry.npmjs.org/@ot-builder/io-bin-metric/-/io-bin-metric-1.3.1.tgz";
+        sha512 = "vq6y9K8vUIfQ3EHYZeQ2e6T1UTznFPNDo/tkAK9lmwC0QhEBAIt/qIR8ntXd6I5gvDJt9JcO3GtsvD4nJW3/fA==";
       };
     };
-    "@ot-builder/io-bin-name-1.3.0" = {
+    "@ot-builder/io-bin-name-1.3.1" = {
       name = "_at_ot-builder_slash_io-bin-name";
       packageName = "@ot-builder/io-bin-name";
-      version = "1.3.0";
+      version = "1.3.1";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@ot-builder/io-bin-name/-/io-bin-name-1.3.0.tgz";
-        sha512 = "04lTnQa1Eg6maFyP0WuUTkSLzU4QdcAvh7PYyGDZSdIyg/RPl1g7ymzOyi7P3DGdkH4FNORyS2DJ778v9J5OgA==";
+        url = "https://registry.npmjs.org/@ot-builder/io-bin-name/-/io-bin-name-1.3.1.tgz";
+        sha512 = "rzbZoPm4Wxk6nLdeipRhZHgSOjP0WDMEZCTYsFsL8ttlthtwSWH1/FVGe3z0yxgL3W9MVtTRWZNyiaT3/DOKrA==";
       };
     };
-    "@ot-builder/io-bin-sfnt-1.3.0" = {
+    "@ot-builder/io-bin-sfnt-1.3.1" = {
       name = "_at_ot-builder_slash_io-bin-sfnt";
       packageName = "@ot-builder/io-bin-sfnt";
-      version = "1.3.0";
+      version = "1.3.1";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@ot-builder/io-bin-sfnt/-/io-bin-sfnt-1.3.0.tgz";
-        sha512 = "9a/VKD5JlRGEDsM1I0boismi27TrSl8sHJXoPoBh3EFtatLRbbgcYp4fs2UJYp/pvpIT4k0Ti0gp5e4Q7z08eA==";
+        url = "https://registry.npmjs.org/@ot-builder/io-bin-sfnt/-/io-bin-sfnt-1.3.1.tgz";
+        sha512 = "CzGr3sd3hmC66+gMDslBSwAvBjsqoJ/I8LIzz/YbCLOulC1dNKMqfkTHD9kmK26OYTD3ZlPn0f19vXwtkZ70AQ==";
       };
     };
-    "@ot-builder/io-bin-ttf-1.3.0" = {
+    "@ot-builder/io-bin-ttf-1.3.1" = {
       name = "_at_ot-builder_slash_io-bin-ttf";
       packageName = "@ot-builder/io-bin-ttf";
-      version = "1.3.0";
+      version = "1.3.1";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@ot-builder/io-bin-ttf/-/io-bin-ttf-1.3.0.tgz";
-        sha512 = "RLvDBBTVkInXtC9hpl8oi30DudL4oy41FUEMOoCYyWpw8tvcSOpEyqHtf46X3ehC8IdPQIsGMRRchyZFOUclZw==";
+        url = "https://registry.npmjs.org/@ot-builder/io-bin-ttf/-/io-bin-ttf-1.3.1.tgz";
+        sha512 = "kVLoeI4l14gMR3uMiNVpP/MN0VXxR/rUyMZGKKALq1DmwjKUdIb0drbXOUXUw4lNnkc4jq/82wM+vyVIkPS9zw==";
       };
     };
-    "@ot-builder/io-bin-vtt-private-1.3.0" = {
+    "@ot-builder/io-bin-vtt-private-1.3.1" = {
       name = "_at_ot-builder_slash_io-bin-vtt-private";
       packageName = "@ot-builder/io-bin-vtt-private";
-      version = "1.3.0";
+      version = "1.3.1";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@ot-builder/io-bin-vtt-private/-/io-bin-vtt-private-1.3.0.tgz";
-        sha512 = "ZLUmXlwX3Oc83QPUUCLMlnnhyEMmN+iscyagA1fWGYyPqjagRpTAet5PVSpSkdIqosT3QZw2eZBxzrXUHB4eqw==";
+        url = "https://registry.npmjs.org/@ot-builder/io-bin-vtt-private/-/io-bin-vtt-private-1.3.1.tgz";
+        sha512 = "mkh/lYFJWM9bm5wA5xiH0AXG1imWsDJR5/7Diwyq0C0lurzwNfGeDlCMG3TPc+NRA598dWX9rHkYu/v8pVkgBg==";
       };
     };
-    "@ot-builder/ot-1.3.0" = {
+    "@ot-builder/ot-1.3.1" = {
       name = "_at_ot-builder_slash_ot";
       packageName = "@ot-builder/ot";
-      version = "1.3.0";
+      version = "1.3.1";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@ot-builder/ot/-/ot-1.3.0.tgz";
-        sha512 = "8tnizbMO9o905/SLC1eEr8VQBKssGDDPiSSiUCA8f00gzLkrrTjpV4zgv9LSEY5YL260e0yEbg4IlZcJwtGBJA==";
+        url = "https://registry.npmjs.org/@ot-builder/ot/-/ot-1.3.1.tgz";
+        sha512 = "kdWupASaMG2AbBl9c9+QQ/mFKaNu+oTCUVfAvBIjf370Q+oR5A0Ri+4MqVRB5Aspls250l6WoNMElaceL1QjNw==";
       };
     };
-    "@ot-builder/ot-encoding-1.3.0" = {
+    "@ot-builder/ot-encoding-1.3.1" = {
       name = "_at_ot-builder_slash_ot-encoding";
       packageName = "@ot-builder/ot-encoding";
-      version = "1.3.0";
+      version = "1.3.1";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@ot-builder/ot-encoding/-/ot-encoding-1.3.0.tgz";
-        sha512 = "rLndCSJj11TsOvlPumcwfJKqJCyx4FEV+rn6rjKGXCpSeeSrNWhLIyCBZThXwJwCNY2OdqZtl8My3/xefS3H7g==";
+        url = "https://registry.npmjs.org/@ot-builder/ot-encoding/-/ot-encoding-1.3.1.tgz";
+        sha512 = "oQ8chRnkdnYZh+s9w+ToLkjNUtqxUma3uLY7a6AdFsV91YugIr5kAFTIokBp7Mo4mqdWcE93HooAryaEulPEJg==";
       };
     };
-    "@ot-builder/ot-ext-private-1.3.0" = {
+    "@ot-builder/ot-ext-private-1.3.1" = {
       name = "_at_ot-builder_slash_ot-ext-private";
       packageName = "@ot-builder/ot-ext-private";
-      version = "1.3.0";
+      version = "1.3.1";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@ot-builder/ot-ext-private/-/ot-ext-private-1.3.0.tgz";
-        sha512 = "Tiie59wQvM8ZRtTrprjuHrrsQ2YBI2mTMFzzro6L+q4glMqzFi2nkGrBapd6Z9dx8x7TI8NGiEjlbjefEhx0RQ==";
+        url = "https://registry.npmjs.org/@ot-builder/ot-ext-private/-/ot-ext-private-1.3.1.tgz";
+        sha512 = "ZIkGHqGu4+flRAntXgdHVApVbBVvzjI0nyRr+31/JVvC4h1ZLO+okBnCfTvUcGsfqRwSE1p4htWpKEWf+0AK3A==";
       };
     };
-    "@ot-builder/ot-glyphs-1.3.0" = {
+    "@ot-builder/ot-glyphs-1.3.1" = {
       name = "_at_ot-builder_slash_ot-glyphs";
       packageName = "@ot-builder/ot-glyphs";
-      version = "1.3.0";
+      version = "1.3.1";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@ot-builder/ot-glyphs/-/ot-glyphs-1.3.0.tgz";
-        sha512 = "NXXcqydqoZ2+9fvam/5ybWdWAXL6JIyCQQluMuRMYvtT0GrZE/D7q2C/h0wiDI2PWljMS1wRl855A8fryHIOfg==";
+        url = "https://registry.npmjs.org/@ot-builder/ot-glyphs/-/ot-glyphs-1.3.1.tgz";
+        sha512 = "1/I5qFAeVMh2G9XlYplgmQGHZIvlm+wI51RyCyUiISCtk7LLYtfwD5iw3BvG20FhVH5VMlkdsmDrqDjENuSnSQ==";
       };
     };
-    "@ot-builder/ot-layout-1.3.0" = {
+    "@ot-builder/ot-layout-1.3.1" = {
       name = "_at_ot-builder_slash_ot-layout";
       packageName = "@ot-builder/ot-layout";
-      version = "1.3.0";
+      version = "1.3.1";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@ot-builder/ot-layout/-/ot-layout-1.3.0.tgz";
-        sha512 = "Cifx79+3GjtFouzwL6IlEMMDIk5n2KmSNeNi2ZSy9mIpHmu6MU62UTQZGs2WmTIuLcRv2CQuQnN/kLlNHt9d4A==";
+        url = "https://registry.npmjs.org/@ot-builder/ot-layout/-/ot-layout-1.3.1.tgz";
+        sha512 = "70U5lSA0rzq+1KfUZxrKIUG+PI6reH/5hXRG+4y57vypsV2DDfuCgDAfGxwRo6yyi/2+RLQfqm35oRVQbqjFnw==";
       };
     };
-    "@ot-builder/ot-metadata-1.3.0" = {
+    "@ot-builder/ot-metadata-1.3.1" = {
       name = "_at_ot-builder_slash_ot-metadata";
       packageName = "@ot-builder/ot-metadata";
-      version = "1.3.0";
+      version = "1.3.1";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@ot-builder/ot-metadata/-/ot-metadata-1.3.0.tgz";
-        sha512 = "Qxb+vKKKmlnlIujvp/0ag1P4zqW3lFZ2D/WXbUJWunf2vQMLAkcPWI7qJy7ZNHDIcvT0Nva/JuXpbuKiQWarwg==";
+        url = "https://registry.npmjs.org/@ot-builder/ot-metadata/-/ot-metadata-1.3.1.tgz";
+        sha512 = "XIkF8N3YgI7aAfLzJpQUPuhCBRlf6sb6q3vME+xcaZsvv4dsT24Zi11ICQW/dxTcQDA2h8Rj7OnFg2O2I7JDzw==";
       };
     };
-    "@ot-builder/ot-name-1.3.0" = {
+    "@ot-builder/ot-name-1.3.1" = {
       name = "_at_ot-builder_slash_ot-name";
       packageName = "@ot-builder/ot-name";
-      version = "1.3.0";
+      version = "1.3.1";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@ot-builder/ot-name/-/ot-name-1.3.0.tgz";
-        sha512 = "EKLpWujBo5Gg8SM6ENzXmsezGSMAyKRTBucdYwM8Dkt41q1rnTJiZKkF7clC2uBO2jCeTIxRlan9yergdaPWzg==";
+        url = "https://registry.npmjs.org/@ot-builder/ot-name/-/ot-name-1.3.1.tgz";
+        sha512 = "CPbbNSgiy1YohipP638AEzrCGxZn8HOYtR17VIUbGE4DTToaFgGNbzuXnHxo2Gujvsk3PvFTC4Yu6VjYg3R8vw==";
       };
     };
-    "@ot-builder/ot-sfnt-1.3.0" = {
+    "@ot-builder/ot-sfnt-1.3.1" = {
       name = "_at_ot-builder_slash_ot-sfnt";
       packageName = "@ot-builder/ot-sfnt";
-      version = "1.3.0";
+      version = "1.3.1";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@ot-builder/ot-sfnt/-/ot-sfnt-1.3.0.tgz";
-        sha512 = "8ZQUlp/ox5OKrpCgueTfplag2bw4GQ9qqrsC/hGxXwFzcJxS/o1OIwfpkV/Rx7A4Edx4jn/Ts8Y/C67AGYPlpQ==";
+        url = "https://registry.npmjs.org/@ot-builder/ot-sfnt/-/ot-sfnt-1.3.1.tgz";
+        sha512 = "RxzBnK3S1Lh+fWW23jLss22S5hH8RBIpQTgbujR5B2DgoXvcawGlIFjNiI18YOuApJySicEnCzbV3rnVY3u4sA==";
       };
     };
-    "@ot-builder/ot-standard-glyph-namer-1.3.0" = {
+    "@ot-builder/ot-standard-glyph-namer-1.3.1" = {
       name = "_at_ot-builder_slash_ot-standard-glyph-namer";
       packageName = "@ot-builder/ot-standard-glyph-namer";
-      version = "1.3.0";
+      version = "1.3.1";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@ot-builder/ot-standard-glyph-namer/-/ot-standard-glyph-namer-1.3.0.tgz";
-        sha512 = "tKYXVcpaGTZSGypiqnYIZASzDrQhh6AVmu7fN1AUfGYmI8AMnPVC4osdksRpCTmi4HcgfMp4osichTGSJVpCWw==";
+        url = "https://registry.npmjs.org/@ot-builder/ot-standard-glyph-namer/-/ot-standard-glyph-namer-1.3.1.tgz";
+        sha512 = "QgcdlBV/G5Faf17OTjTcv5QcHhvwI2UE2YU+LmZbruozsloBR3hodliovS9iOUL5oRjolSce8Yk4hKd5zhcldg==";
       };
     };
-    "@ot-builder/ot-vtt-private-1.3.0" = {
+    "@ot-builder/ot-vtt-private-1.3.1" = {
       name = "_at_ot-builder_slash_ot-vtt-private";
       packageName = "@ot-builder/ot-vtt-private";
-      version = "1.3.0";
+      version = "1.3.1";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@ot-builder/ot-vtt-private/-/ot-vtt-private-1.3.0.tgz";
-        sha512 = "RdhTIYoDUjkyZk7ZmMjRx0rT0KrcdHedmLvLQtmB3tYD+0NQlNLJuLkKDBbcTHZwW05aY/gdN0Yv2wbxfQaryg==";
+        url = "https://registry.npmjs.org/@ot-builder/ot-vtt-private/-/ot-vtt-private-1.3.1.tgz";
+        sha512 = "JbWU6WMzvjL9XRZNE2hzqC1DlunOMZy7fzW0YXcCmIfc8++gn2KaIZJ9PVjpoEXpILTPY+QtIr1R2x8Apjn2qg==";
       };
     };
-    "@ot-builder/prelude-1.3.0" = {
+    "@ot-builder/prelude-1.3.1" = {
       name = "_at_ot-builder_slash_prelude";
       packageName = "@ot-builder/prelude";
-      version = "1.3.0";
+      version = "1.3.1";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@ot-builder/prelude/-/prelude-1.3.0.tgz";
-        sha512 = "E4LvaFA74YEKNFkzmbCyiooV31e1p/16Ajr8/Pvf8OlQGSGf0UkbZVOikpdJZBTr4kL6mpQsGRAo+xJHmeIviw==";
+        url = "https://registry.npmjs.org/@ot-builder/prelude/-/prelude-1.3.1.tgz";
+        sha512 = "uF0nQ9wIzlZ8zxrLqqU3vHPnDxMxzGsdmJrFY1AhtRsc4W8zJg5aPMC+Lpf1eIXVnAJUpolOLIILapNs+UMs1Q==";
       };
     };
-    "@ot-builder/primitive-1.3.0" = {
+    "@ot-builder/primitive-1.3.1" = {
       name = "_at_ot-builder_slash_primitive";
       packageName = "@ot-builder/primitive";
-      version = "1.3.0";
+      version = "1.3.1";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@ot-builder/primitive/-/primitive-1.3.0.tgz";
-        sha512 = "KqVxt5YdH/1gusrUAenytoo+MtzSg2YyXHXBfdP9YLL5HE72gG6irVJy1eQFXr4RsZ8GVhhguIrvRZ0gMbnAPw==";
+        url = "https://registry.npmjs.org/@ot-builder/primitive/-/primitive-1.3.1.tgz";
+        sha512 = "ZH/nn4MpX2OSvbbb0Ag0F/23EwiA3vtmFcoVUV5ouip47mZyx0Uc4s/YWjKlD1B5wjQl2s2Aa+bgswO1DiMefw==";
       };
     };
-    "@ot-builder/rectify-1.3.0" = {
+    "@ot-builder/rectify-1.3.1" = {
       name = "_at_ot-builder_slash_rectify";
       packageName = "@ot-builder/rectify";
-      version = "1.3.0";
+      version = "1.3.1";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@ot-builder/rectify/-/rectify-1.3.0.tgz";
-        sha512 = "b3xNK7gTwNa5AFoiFL3cjLcqBk0vHfGrkKcbApImSM74KDUkAGK9ZeefrI1snFzIFmnWFWu5o86+DB2u/1PV8Q==";
+        url = "https://registry.npmjs.org/@ot-builder/rectify/-/rectify-1.3.1.tgz";
+        sha512 = "VlBwTQq4magiorU4DAWSZc+Ee4JzfNoUHoC1tIc62Qa0sEE0q3cTIwX8gwr7Gb/AIB7gYra6b0GzNymzOtFTow==";
       };
     };
-    "@ot-builder/stat-glyphs-1.3.0" = {
+    "@ot-builder/stat-glyphs-1.3.1" = {
       name = "_at_ot-builder_slash_stat-glyphs";
       packageName = "@ot-builder/stat-glyphs";
-      version = "1.3.0";
+      version = "1.3.1";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@ot-builder/stat-glyphs/-/stat-glyphs-1.3.0.tgz";
-        sha512 = "TQqinShddh7lBkQMQxZV9Ry4HJGsFUThgIWanh1ztVp9wJjPiXuJN+G8d/ryQflO5syGGioAMQjMsojLIQDG1g==";
+        url = "https://registry.npmjs.org/@ot-builder/stat-glyphs/-/stat-glyphs-1.3.1.tgz";
+        sha512 = "pRMLK4PFhJan4FJgTYnWXdvgDAprwHN18TGZvmoij0fwEtbGbptG639fT0NsdlOOn0U+FSanVU+pHAqvibyHIw==";
       };
     };
-    "@ot-builder/trace-1.3.0" = {
+    "@ot-builder/trace-1.3.1" = {
       name = "_at_ot-builder_slash_trace";
       packageName = "@ot-builder/trace";
-      version = "1.3.0";
+      version = "1.3.1";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@ot-builder/trace/-/trace-1.3.0.tgz";
-        sha512 = "EPHE78+L9mH4rBMkA/Ac+qMW/xLYTpNonxeMHzT+AxZ4ixz1gTY0LU9JtkkG+sdby3sLSLwAKPDaqFYQCQ1B3Q==";
+        url = "https://registry.npmjs.org/@ot-builder/trace/-/trace-1.3.1.tgz";
+        sha512 = "N3DO0OPkZFlqhj0ncjiZCLym+wsr5AuN1k+Se5lOfad2fwzuWi/eWbSxrgFcd4ENfhFj5p+f2P5plygQEFWGQA==";
       };
     };
-    "@ot-builder/var-store-1.3.0" = {
+    "@ot-builder/var-store-1.3.1" = {
       name = "_at_ot-builder_slash_var-store";
       packageName = "@ot-builder/var-store";
-      version = "1.3.0";
+      version = "1.3.1";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@ot-builder/var-store/-/var-store-1.3.0.tgz";
-        sha512 = "7wuUX8GlosMhOU92xClWBUELkKtpszsouuPAZQsbHIoz4WaUUEYfVwpTB1Xcj3UA0M/eTSmM1rIlB0SFJ2jywQ==";
+        url = "https://registry.npmjs.org/@ot-builder/var-store/-/var-store-1.3.1.tgz";
+        sha512 = "8/OfcmSoMyOojFGFdRJXMeFDs2MbWQkeq3mMIOReMJ4Eai0tM5mv/Iz+ml9P1soCb6H5vHJGHPvz2jSVH/k0xA==";
       };
     };
-    "@ot-builder/variance-1.3.0" = {
+    "@ot-builder/variance-1.3.1" = {
       name = "_at_ot-builder_slash_variance";
       packageName = "@ot-builder/variance";
-      version = "1.3.0";
+      version = "1.3.1";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@ot-builder/variance/-/variance-1.3.0.tgz";
-        sha512 = "snCKMC8X/HIJVmcqAiRSmA7LtJyDFxaBshIzqOxWYC4X8rLwcMOzpiKLGCdxIpJq38vbmb3QS9WZmjrzgKMN8w==";
+        url = "https://registry.npmjs.org/@ot-builder/variance/-/variance-1.3.1.tgz";
+        sha512 = "b/XIQjy72e0R0v1OQVzEVDfX/tt+L7toVpborgqbWEW+Cl43ZlBFXBgQQ/8FkWSWkbrNjNrVuI36WkvvIJDbzA==";
       };
     };
     "@parcel/fs-1.11.0" = {
@@ -7321,24 +7285,6 @@ let
         sha512 = "qjd88DrCxupx/kJD5yQgZdcYKZKSIGBVDIBE1/LTGcNm3d2Np/jxojkdePDdfnBHJc5W7vSMpbJ1aB7p/Py69A==";
       };
     };
-    "@types/node-16.10.4" = {
-      name = "_at_types_slash_node";
-      packageName = "@types/node";
-      version = "16.10.4";
-      src = fetchurl {
-        url = "https://registry.npmjs.org/@types/node/-/node-16.10.4.tgz";
-        sha512 = "EITwVTX5B4nDjXjGeQAfXOrm+Jn+qNjDmyDRtWoD+wZsl/RDPRTFRKivs4Mt74iOFlLOrE5+Kf+p5yjyhm3+cA==";
-      };
-    };
-    "@types/node-16.11.6" = {
-      name = "_at_types_slash_node";
-      packageName = "@types/node";
-      version = "16.11.6";
-      src = fetchurl {
-        url = "https://registry.npmjs.org/@types/node/-/node-16.11.6.tgz";
-        sha512 = "ua7PgUoeQFjmWPcoo9khiPum3Pd60k4/2ZGXt18sm2Slk0W0xZTqt5Y0Ny1NyBiN1EVQ/+FaF9NcY4Qe6rwk5w==";
-      };
-    };
     "@types/node-16.11.7" = {
       name = "_at_types_slash_node";
       packageName = "@types/node";
@@ -7348,24 +7294,6 @@ let
         sha512 = "QB5D2sqfSjCmTuWcBWyJ+/44bcjO7VbjSbOE0ucoVbAsSNQc4Lt6QkgkVXkTDwkL4z/beecZNDvVX15D4P8Jbw==";
       };
     };
-    "@types/node-16.7.3" = {
-      name = "_at_types_slash_node";
-      packageName = "@types/node";
-      version = "16.7.3";
-      src = fetchurl {
-        url = "https://registry.npmjs.org/@types/node/-/node-16.7.3.tgz";
-        sha512 = "S6gm2sm9xIRWTxD7Ttj8N1ZrYfqdqZEU38Nwnrhd6krk7zf8vdgMgzz8hpAX9CfmXaJfP+Vqy2EhJpVavNEocg==";
-      };
-    };
-    "@types/node-16.9.1" = {
-      name = "_at_types_slash_node";
-      packageName = "@types/node";
-      version = "16.9.1";
-      src = fetchurl {
-        url = "https://registry.npmjs.org/@types/node/-/node-16.9.1.tgz";
-        sha512 = "QpLcX9ZSsq3YYUUnD3nFDY8H7wctAhQj/TFKL8Ya8v5fMm3CFXxo8zStsLAl780ltoYoo1WvKUVGBQK+1ifr7g==";
-      };
-    };
     "@types/node-6.14.13" = {
       name = "_at_types_slash_node";
       packageName = "@types/node";
@@ -9715,13 +9643,13 @@ let
         sha512 = "SMJOdDP6LqTkD0Uq8qLi+gMwSt0imXLSV080qFVwJCpH9U6Mb+SUGHAXM0KNbcBPguytWyvFxcHgMLe2D2XSpw==";
       };
     };
-    "ajv-8.7.1" = {
+    "ajv-8.8.0" = {
       name = "ajv";
       packageName = "ajv";
-      version = "8.7.1";
+      version = "8.8.0";
       src = fetchurl {
-        url = "https://registry.npmjs.org/ajv/-/ajv-8.7.1.tgz";
-        sha512 = "gPpOObTO1QjbnN1sVMjJcp1TF9nggMfO4MBR5uQl6ZVTOaEPq5i4oq/6R9q2alMMPB3eg53wFv1RuJBLuxf3Hw==";
+        url = "https://registry.npmjs.org/ajv/-/ajv-8.8.0.tgz";
+        sha512 = "L+cJ/+pkdICMueKR6wIx3VP2fjIx3yAhuvadUv/osv9yFD7OVZy442xFF+Oeu3ZvmhBGQzoF6mTSt+LUWBmGQg==";
       };
     };
     "ajv-errors-1.0.1" = {
@@ -11596,15 +11524,6 @@ let
         sha512 = "TR2mEZFVOj2pLStYxLht7TyfuRzaydfpxr3k9RpHIzMgw7A64dzsdqCxH1WJyQdoe8T10nDXd9wnEigmiuHIZw==";
       };
     };
-    "async-3.2.1" = {
-      name = "async";
-      packageName = "async";
-      version = "3.2.1";
-      src = fetchurl {
-        url = "https://registry.npmjs.org/async/-/async-3.2.1.tgz";
-        sha512 = "XdD5lRO/87udXCMC9meWdYiR+Nq6ZjUfXidViUZGu2F1MO4T3XwZ1et0hb2++BgLfhyJwy44BGB/yx80ABx8hg==";
-      };
-    };
     "async-3.2.2" = {
       name = "async";
       packageName = "async";
@@ -11758,15 +11677,6 @@ let
         sha1 = "1e762817d849ce44bfac07925a42036787061b15";
       };
     };
-    "asyncjs-util-1.2.6" = {
-      name = "asyncjs-util";
-      packageName = "asyncjs-util";
-      version = "1.2.6";
-      src = fetchurl {
-        url = "https://registry.npmjs.org/asyncjs-util/-/asyncjs-util-1.2.6.tgz";
-        sha512 = "PxQ2drzeOUe20HsjIXOlfw76Ci8RQkF2B95arcQap02jJ3lByNKkC3MtVFhIWF+FYl738tD/tZHOlUuYfamFvw==";
-      };
-    };
     "asyncjs-util-1.2.7" = {
       name = "asyncjs-util";
       packageName = "asyncjs-util";
@@ -11956,13 +11866,13 @@ let
         sha1 = "00f35b2d27ac91b1f0d3ef2084c98cf1d1f0adc3";
       };
     };
-    "aws-sdk-2.1027.0" = {
+    "aws-sdk-2.1028.0" = {
       name = "aws-sdk";
       packageName = "aws-sdk";
-      version = "2.1027.0";
+      version = "2.1028.0";
       src = fetchurl {
-        url = "https://registry.npmjs.org/aws-sdk/-/aws-sdk-2.1027.0.tgz";
-        sha512 = "j3UjPV9hzyCvkmfcbhRscMggdmrPqlhvo8QzkXCGFfPXjZMh1OJd4HkCEH2NaunzLOyF2Y3QzxKrGOLMT7sNzg==";
+        url = "https://registry.npmjs.org/aws-sdk/-/aws-sdk-2.1028.0.tgz";
+        sha512 = "OmR0NcpU8zsDcUOZhM+eZ6CzlUFtuaEuRyjm6mxDO0KI7lJAp7/NzB6tcellRrgWxL+NO7b5TSxi+m28qu5ocQ==";
       };
     };
     "aws-sdk-2.920.0" = {
@@ -13477,6 +13387,15 @@ let
         sha512 = "5DcLxGUDejgNBYcieMIUfjORtUeNWl828VWLHJGVKZCb4zIS1oOySTUr0LGmcqJBQgTBz3bGbRQla4FgrdQEIQ==";
       };
     };
+    "bitcoinjs-lib-6.0.0" = {
+      name = "bitcoinjs-lib";
+      packageName = "bitcoinjs-lib";
+      version = "6.0.0";
+      src = fetchurl {
+        url = "https://registry.npmjs.org/bitcoinjs-lib/-/bitcoinjs-lib-6.0.0.tgz";
+        sha512 = "KYx81rVE4LDbZcHfE375NCX4CDeZuz7HECZm/KAmqKMY2jpD3ZcUnI7Fm+QX5EMF/xmtzzfrNL/BNxo8o0iOQg==";
+      };
+    };
     "bitfield-0.1.0" = {
       name = "bitfield";
       packageName = "bitfield";
@@ -13963,22 +13882,13 @@ let
         sha512 = "zEvNSymgMeMMeFwWmwpklFoN/OJA3YO/pVgFTBV3TVq5ulfS0+mVKEGfeInEQESoaSVK1dsVPGr2RLD22uH/aQ==";
       };
     };
-    "bolt03-1.2.11" = {
+    "bolt03-1.2.12" = {
       name = "bolt03";
       packageName = "bolt03";
-      version = "1.2.11";
-      src = fetchurl {
-        url = "https://registry.npmjs.org/bolt03/-/bolt03-1.2.11.tgz";
-        sha512 = "IFZBOz2FkBh1GwYtxiX2V+tZH5DPn15c7QoikYPKoSc5Khubhfu7bNWfNpdSf1s2/feV8+UjOQ6bzzbkjsYRBg==";
-      };
-    };
-    "bolt07-1.7.3" = {
-      name = "bolt07";
-      packageName = "bolt07";
-      version = "1.7.3";
+      version = "1.2.12";
       src = fetchurl {
-        url = "https://registry.npmjs.org/bolt07/-/bolt07-1.7.3.tgz";
-        sha512 = "zXhf60qEpFXwRTeoaJ+0SyPw/jzBtIHZLCJBvaa0rFGiiQKdWXdaiIWeyIkxl74p/UGUv4BQsbkAgB0Em/1QOQ==";
+        url = "https://registry.npmjs.org/bolt03/-/bolt03-1.2.12.tgz";
+        sha512 = "kGtY3c2gdtsYhLCgcAmNvuGlDWlXJ2ysjuFIF39uQTXUykvI8icAnIzAxlZirhtqmRA3uRq4LB6M3BXbGShFrw==";
       };
     };
     "bolt07-1.7.4" = {
@@ -13990,15 +13900,6 @@ let
         sha512 = "y82Na9vEBY+rqjJhjYMFAch70nWvbL5OiEPFqNf7cGTtQfG7g/Vui2KnemrX1mxEw2SgccF+Rn1NSRm9HFtu3w==";
       };
     };
-    "bolt09-0.1.5" = {
-      name = "bolt09";
-      packageName = "bolt09";
-      version = "0.1.5";
-      src = fetchurl {
-        url = "https://registry.npmjs.org/bolt09/-/bolt09-0.1.5.tgz";
-        sha512 = "oT1+erg21vat55oXNd7nNEkCO0FQnmaraFZuyXFyeVk7dZCm/3vgic0qK1VuUSV+ksYXJfRKYC4AqfYrtHNPZg==";
-      };
-    };
     "bolt09-0.2.0" = {
       name = "bolt09";
       packageName = "bolt09";
@@ -14512,13 +14413,13 @@ let
         sha512 = "HI4lPveGKUR0x2StIz+2FXfDk9SfVMrxn6PLh1JeGUwcuoDkdKZebWiyLRJ68iIPDpMI4JLVDf7S7XzslgWOhw==";
       };
     };
-    "browserslist-4.17.6" = {
+    "browserslist-4.18.0" = {
       name = "browserslist";
       packageName = "browserslist";
-      version = "4.17.6";
+      version = "4.18.0";
       src = fetchurl {
-        url = "https://registry.npmjs.org/browserslist/-/browserslist-4.17.6.tgz";
-        sha512 = "uPgz3vyRTlEiCv4ee9KlsKgo2V6qPk7Jsn0KAn2OBqbqKo3iNcPEC1Ti6J4dwnz+aIRfEEEuOzC9IBk8tXUomw==";
+        url = "https://registry.npmjs.org/browserslist/-/browserslist-4.18.0.tgz";
+        sha512 = "ER2M0g5iAR84fS/zjBDqEgU6iO5fS9JI2EkHr5zxDxYEFk3LjhU9Vpp/INb6RMQphxko7PDV1FH38H/qVP5yCA==";
       };
     };
     "brq-0.1.8" = {
@@ -15710,15 +15611,6 @@ let
         sha512 = "Cg8/ZSBEa8ZVY9HspcGUYaK63d/bN7rqS3CYCzEGUxuYv6UlmcjzDUz2fCFFHyTvUW5Pk0I+3hkA3iXlIj6guA==";
       };
     };
-    "cbor-8.0.0" = {
-      name = "cbor";
-      packageName = "cbor";
-      version = "8.0.0";
-      src = fetchurl {
-        url = "https://registry.npmjs.org/cbor/-/cbor-8.0.0.tgz";
-        sha512 = "nMmaLWbj7+bC6MsApKRIig8h+yjgNLhPLXaCelq5+C7mpWsHgIcseZSdvgexSY5uE1Q3m2uPvIDZwSdxdo7qig==";
-      };
-    };
     "cbor-8.0.2" = {
       name = "cbor";
       packageName = "cbor";
@@ -15755,22 +15647,22 @@ let
         sha512 = "eyrF0jiFpY+3drT6383f1qhkbGsLSifNAjA61IUjZjmLCWjItY6LB9ft9YhoDgwfmclB2zhu51Lc7+95b8NRAg==";
       };
     };
-    "cdk8s-1.1.31" = {
+    "cdk8s-1.1.33" = {
       name = "cdk8s";
       packageName = "cdk8s";
-      version = "1.1.31";
+      version = "1.1.33";
       src = fetchurl {
-        url = "https://registry.npmjs.org/cdk8s/-/cdk8s-1.1.31.tgz";
-        sha512 = "mPFT6pSE4n8p5wE6IjJZeCfJAU5kZBmSjYIbT3Jkz4KYtiSSbdKB3tD/b37VL4RZCOv4OqCAU3mF87BgB+xu0w==";
+        url = "https://registry.npmjs.org/cdk8s/-/cdk8s-1.1.33.tgz";
+        sha512 = "+ts6ksmpPxryb7MB6hlNF1NNqLy/n2D/DzqW/dcB4ymML7iaXDrCwkWWOqaQCIE5SL1rm37uBnX/pyjDOtsn8A==";
       };
     };
-    "cdk8s-plus-22-1.0.0-beta.38" = {
+    "cdk8s-plus-22-1.0.0-beta.40" = {
       name = "cdk8s-plus-22";
       packageName = "cdk8s-plus-22";
-      version = "1.0.0-beta.38";
+      version = "1.0.0-beta.40";
       src = fetchurl {
-        url = "https://registry.npmjs.org/cdk8s-plus-22/-/cdk8s-plus-22-1.0.0-beta.38.tgz";
-        sha512 = "tSBAA6H8hSnuMWFWmFepGsS+gMh+3bWCbKCRL3FfJbh7iH9H1SESmWNUgAMMwzoFKCT3MyKSVt6gbbisP6LOlA==";
+        url = "https://registry.npmjs.org/cdk8s-plus-22/-/cdk8s-plus-22-1.0.0-beta.40.tgz";
+        sha512 = "5BMhOy2wJyruukF9cKkqXgrVlI6UiZZaEnBmLwEoOMWi/v3NoQPcsHT9CVTauUEfSFlzBb0iFcuqrafYWIpYaw==";
       };
     };
     "cdktf-0.7.0" = {
@@ -23577,6 +23469,15 @@ let
         sha512 = "nagl3RYrbNv6kQkeJIpt6NJZy8twLB/2vtz6yN9Z4vRKHN4/QZJIEbqohALSgwKdnksuY3k5Addp5lg8sVoVcQ==";
       };
     };
+    "ecpair-1.0.1" = {
+      name = "ecpair";
+      packageName = "ecpair";
+      version = "1.0.1";
+      src = fetchurl {
+        url = "https://registry.npmjs.org/ecpair/-/ecpair-1.0.1.tgz";
+        sha512 = "5qPa0GVZJI1FAMS+4GZBWXS/bzY7/p2ehuGuHPqvsRWe2yXDc4Bgvf89BMJz87pqcW7+ogGQkLZfwflMr/RPgQ==";
+      };
+    };
     "ecstatic-4.1.4" = {
       name = "ecstatic";
       packageName = "ecstatic";
@@ -23703,13 +23604,13 @@ let
         sha512 = "U9dKi10V9w/BdIVB8a8dTKYLK3Q1d2WZ+Yo5qfM3XX/O4jI7KpnwgvWgGoVv0jTWPC2NlebF00ffWS/8NfUAtA==";
       };
     };
-    "electron-to-chromium-1.3.895" = {
+    "electron-to-chromium-1.3.896" = {
       name = "electron-to-chromium";
       packageName = "electron-to-chromium";
-      version = "1.3.895";
+      version = "1.3.896";
       src = fetchurl {
-        url = "https://registry.npmjs.org/electron-to-chromium/-/electron-to-chromium-1.3.895.tgz";
-        sha512 = "9Ww3fB8CWctjqHwkOt7DQbMZMpal2x2reod+/lU4b9axO1XJEDUpPMBxs7YnjLhhqpKXIIB5SRYN/B4K0QpvyQ==";
+        url = "https://registry.npmjs.org/electron-to-chromium/-/electron-to-chromium-1.3.896.tgz";
+        sha512 = "NcGkBVXePiuUrPLV8IxP43n1EOtdg+dudVjrfVEUd/bOqpQUFZ2diL5PPYzbgEhZFEltdXV3AcyKwGnEQ5lhMA==";
       };
     };
     "electrum-client-git://github.com/janoside/electrum-client" = {
@@ -24137,13 +24038,13 @@ let
         sha512 = "xEAAY0msNnESNPc00e19y5heTPX4y/TJ36gr8t1voOaNmTojP9b3oK3BbJLFufW2XFPQaaijpFewm2g2Um3uqA==";
       };
     };
-    "engine.io-parser-5.0.1" = {
+    "engine.io-parser-5.0.2" = {
       name = "engine.io-parser";
       packageName = "engine.io-parser";
-      version = "5.0.1";
+      version = "5.0.2";
       src = fetchurl {
-        url = "https://registry.npmjs.org/engine.io-parser/-/engine.io-parser-5.0.1.tgz";
-        sha512 = "j4p3WwJrG2k92VISM0op7wiq60vO92MlF3CRGxhKHy9ywG1/Dkc72g0dXeDQ+//hrcDn8gqQzoEkdO9FN0d9AA==";
+        url = "https://registry.npmjs.org/engine.io-parser/-/engine.io-parser-5.0.2.tgz";
+        sha512 = "wuiO7qO/OEkPJSFueuATIXtrxF7/6GTbAO9QLv7nnbjwZ5tYhLm9zxvLwxstRs0dcT0KUlWTjtIOs1T86jt12g==";
       };
     };
     "enhanced-resolve-2.3.0" = {
@@ -29502,22 +29403,13 @@ let
         sha1 = "2edeeb958084d0f8ea7988e5d995b1c7dfc14777";
       };
     };
-    "goldengate-10.4.0" = {
-      name = "goldengate";
-      packageName = "goldengate";
-      version = "10.4.0";
-      src = fetchurl {
-        url = "https://registry.npmjs.org/goldengate/-/goldengate-10.4.0.tgz";
-        sha512 = "GWQgk3aaev6LVJbaRHZVWKSE7l+mAkcN9dMwdWgC1LU36CdA7Z/5n2LmdZvkmi2M47+Eog3/4rQfnK1r1I0vQA==";
-      };
-    };
-    "goldengate-10.4.1" = {
+    "goldengate-10.4.2" = {
       name = "goldengate";
       packageName = "goldengate";
-      version = "10.4.1";
+      version = "10.4.2";
       src = fetchurl {
-        url = "https://registry.npmjs.org/goldengate/-/goldengate-10.4.1.tgz";
-        sha512 = "X3jniV7yV5gG9aOKgKHqflyGmOaNDm1xLfnUdhzRAqlhW7P0vj7VT3v3bm2vfy7ciG53FxW7SMDV9nZBvTyYvg==";
+        url = "https://registry.npmjs.org/goldengate/-/goldengate-10.4.2.tgz";
+        sha512 = "VZ0VPPIuiSO5/ZZr/UqFP3X3Yv04/TZxIe+SO+Ceqy43ulthPZcnrWsB8hYW2gqZzOPJeVJaYaX9FmL70kYITw==";
       };
     };
     "gonzales-pe-4.3.0" = {
@@ -32662,13 +32554,13 @@ let
         sha512 = "uJ4nbH00MM9fjTJ5xdw0zzvtXMkeGb0WV6dzSWvFv2/+ks6FIhpkt+Ge/eLdh0Ah6Vjw5pLMyNfoHQpRDRVFbQ==";
       };
     };
-    "ink-text-input-4.0.1" = {
+    "ink-text-input-4.0.2" = {
       name = "ink-text-input";
       packageName = "ink-text-input";
-      version = "4.0.1";
+      version = "4.0.2";
       src = fetchurl {
-        url = "https://registry.npmjs.org/ink-text-input/-/ink-text-input-4.0.1.tgz";
-        sha512 = "wiqkrB2tgnCnv51r2LpNLVfgrd/V+UXF3ccry+/Q7on9CBt8LVavX6NDYRMdXljuM+CcFV/sVro0bCr5oxB05w==";
+        url = "https://registry.npmjs.org/ink-text-input/-/ink-text-input-4.0.2.tgz";
+        sha512 = "euuugcNExOx5E+qNM1c+pDF7V8yw/xzCRWEfFk1KjQT9CYtaVAYre13YbMFsYPkGD26dvX6XAffUgkwXme/p5Q==";
       };
     };
     "ink-use-stdout-dimensions-1.0.5" = {
@@ -33139,22 +33031,22 @@ let
         sha512 = "CYdFeFexxhv/Bcny+Q0BfOV+ltRlJcd4BBZBYFX/O0u4npJrgZtIcjokegtiSMAvlMTJ+Koq0GBCc//3bueQxw==";
       };
     };
-    "invoices-2.0.0" = {
+    "invoices-2.0.1" = {
       name = "invoices";
       packageName = "invoices";
-      version = "2.0.0";
+      version = "2.0.1";
       src = fetchurl {
-        url = "https://registry.npmjs.org/invoices/-/invoices-2.0.0.tgz";
-        sha512 = "UnU0bS3+cMA2UvYrF5RXp/Hm7v/nYiA3F0GVCOeRmDiZmXAt/eO7KdqyRzewopvhBlev7F7t7GZzRRYY1XE3xg==";
+        url = "https://registry.npmjs.org/invoices/-/invoices-2.0.1.tgz";
+        sha512 = "qd6Os70iotC/P09ArTWsXB3/G8MJRYMkrJQ1k2983kzdKVlROgWobKmdvrA/IFmjg0Ztg/wDkhx49dIQqT8PzQ==";
       };
     };
-    "invoices-2.0.1" = {
+    "invoices-2.0.2" = {
       name = "invoices";
       packageName = "invoices";
-      version = "2.0.1";
+      version = "2.0.2";
       src = fetchurl {
-        url = "https://registry.npmjs.org/invoices/-/invoices-2.0.1.tgz";
-        sha512 = "qd6Os70iotC/P09ArTWsXB3/G8MJRYMkrJQ1k2983kzdKVlROgWobKmdvrA/IFmjg0Ztg/wDkhx49dIQqT8PzQ==";
+        url = "https://registry.npmjs.org/invoices/-/invoices-2.0.2.tgz";
+        sha512 = "d1PX0ivZUw5u5kqIZ4bEajzTmKMe6EHXry4ZypsKT6SuvG4bTmn3sdCz867EhuMNZY2/Yj3/R1LXqCVTtsDPmA==";
       };
     };
     "iota-array-1.0.0" = {
@@ -35696,13 +35588,13 @@ let
         sha512 = "u9Smc2G1USStM+s/x1ru5Sxrl6mPYCbByG1U/hUmqaVsm4tbNyS7CicOSRyuGQYZhTu0h84qkZZQ/I+dzizSVw==";
       };
     };
-    "jsdom-18.0.1" = {
+    "jsdom-18.1.0" = {
       name = "jsdom";
       packageName = "jsdom";
-      version = "18.0.1";
+      version = "18.1.0";
       src = fetchurl {
-        url = "https://registry.npmjs.org/jsdom/-/jsdom-18.0.1.tgz";
-        sha512 = "mgVzrYP4IJiJKVqXkAdBn+jg+nQgPusBxTJulz3m1Y/1RIrkk8aDoNaQE5BNbHwe72WwiwE7k3Av2THXDpvzPQ==";
+        url = "https://registry.npmjs.org/jsdom/-/jsdom-18.1.0.tgz";
+        sha512 = "q6QFAfSGLEUqRJ+GCV6vn6ItZCMARWh1d33wiJZPxc+wMNw7HK71JPmQ4C2lIZAsBH8TiJu4uplach/UcrC6bQ==";
       };
     };
     "jsdom-7.2.2" = {
@@ -35795,13 +35687,13 @@ let
         sha512 = "AjJ0tlrnBatJB7OJ/cn9sFaLpM4Ra7fSkxLlHNWsVE1KFAUnCLIcDloXaytaDmBXY/emxi3/XbWwGUIqbjbCIw==";
       };
     };
-    "jsii-srcmak-0.1.396" = {
+    "jsii-srcmak-0.1.398" = {
       name = "jsii-srcmak";
       packageName = "jsii-srcmak";
-      version = "0.1.396";
+      version = "0.1.398";
       src = fetchurl {
-        url = "https://registry.npmjs.org/jsii-srcmak/-/jsii-srcmak-0.1.396.tgz";
-        sha512 = "io/gnInaCTuxgqA/sueTLm44nlJdcWNeUnrZUMW166VKNp+XCLF4kccLaSM6BwuoLKoSxtOL3BAjfYgqtVNIuQ==";
+        url = "https://registry.npmjs.org/jsii-srcmak/-/jsii-srcmak-0.1.398.tgz";
+        sha512 = "owTEb9AENT/MQQoHIIiAWvD/sTJtooHwlsNTnM3GaBmEZdntsCjYrDbWGZG1baZjRq2d6PBPqVs7EfxHMIUXjA==";
       };
     };
     "json-bigint-1.0.0" = {
@@ -36092,13 +35984,13 @@ let
         sha512 = "0/4Lv6IenJV0qj2oBdgPIAmFiKKnh8qh7bmLFJ+/ZZHLjSeiL3fKKGX3UryvKPbxFbhV+JcYo9KUC19GJ/Z/4A==";
       };
     };
-    "json2jsii-0.2.49" = {
+    "json2jsii-0.2.51" = {
       name = "json2jsii";
       packageName = "json2jsii";
-      version = "0.2.49";
+      version = "0.2.51";
       src = fetchurl {
-        url = "https://registry.npmjs.org/json2jsii/-/json2jsii-0.2.49.tgz";
-        sha512 = "4SzHZSGzlD3FG2599ROxzaW1O3rnV9M+0ZP0TPAcQky31NruMocL21WVjzBzG2EZmM4u7L4JlceHVVFLCmziYw==";
+        url = "https://registry.npmjs.org/json2jsii/-/json2jsii-0.2.51.tgz";
+        sha512 = "r/pye6PVthtdz3wW8vAwL3t0xUt40FIhqlY5bkZJ6OR2jM2WBJWgBuCoLs3YhKxwNRR7uDsfHTAhexX8ga0tUA==";
       };
     };
     "json3-3.2.6" = {
@@ -37532,67 +37424,22 @@ let
         sha512 = "BbqAKApLb9ywUli+0a+PcV04SyJ/N1q/8qgCNe6U97KbPCS1BTksEuHFLYdvc8DltuhfxIUBqDZsC0bBGtl3lA==";
       };
     };
-    "lightning-4.1.3" = {
+    "lightning-4.13.3" = {
       name = "lightning";
       packageName = "lightning";
-      version = "4.1.3";
+      version = "4.13.3";
       src = fetchurl {
-        url = "https://registry.npmjs.org/lightning/-/lightning-4.1.3.tgz";
-        sha512 = "DI21mqAdwBM/Os3pcAnBrpUCoaKQzJFTEv2c+DEJUzPBnpxRGGKGurlT5FDz9QZSTag7YgBb5ghsqtjQ2MlFWg==";
+        url = "https://registry.npmjs.org/lightning/-/lightning-4.13.3.tgz";
+        sha512 = "7behHnEw4PPAZ2BOXr+B80mtPFRnxZESBKkV0fgpniM6siidItxDiZEfyRXB1/5KDON7A/m6qgCkdyljQU/CCA==";
       };
     };
-    "lightning-4.10.7" = {
+    "lightning-4.14.3" = {
       name = "lightning";
       packageName = "lightning";
-      version = "4.10.7";
+      version = "4.14.3";
       src = fetchurl {
-        url = "https://registry.npmjs.org/lightning/-/lightning-4.10.7.tgz";
-        sha512 = "V2IkR55hA0nqMNfjmkgJSGDvkiu+v3hegz2Kj4az3kVFqUMIN9Eb8uFqZ8xKM5PZFBQHaZ59Tm1EZHPPFCNi6A==";
-      };
-    };
-    "lightning-4.12.1" = {
-      name = "lightning";
-      packageName = "lightning";
-      version = "4.12.1";
-      src = fetchurl {
-        url = "https://registry.npmjs.org/lightning/-/lightning-4.12.1.tgz";
-        sha512 = "SXct38/j1LpKRtpxggc7eokwy13QZg7ziChWf+n9LJdMFkZgKmt3RIOwh6UaaKKV462uyJa2m3Sd/j+kInNF6w==";
-      };
-    };
-    "lightning-4.12.2" = {
-      name = "lightning";
-      packageName = "lightning";
-      version = "4.12.2";
-      src = fetchurl {
-        url = "https://registry.npmjs.org/lightning/-/lightning-4.12.2.tgz";
-        sha512 = "vYdmsIeYq5Tzd4k9HQ41VfP26jZfjtyemZEX1TUfhTBxgqgJvlXubhXfkxXaVb9FF2URdJfZRNo2YYHacFozmQ==";
-      };
-    };
-    "lightning-4.13.1" = {
-      name = "lightning";
-      packageName = "lightning";
-      version = "4.13.1";
-      src = fetchurl {
-        url = "https://registry.npmjs.org/lightning/-/lightning-4.13.1.tgz";
-        sha512 = "4pKOAp86o0298Vt7aZRXr0UH7ymq2zRIB+wZlUUoHAZ36rKpeBhsMb1DPDZCh0ntcocYaedkCIXjbz/a5sALVA==";
-      };
-    };
-    "lightning-4.14.1" = {
-      name = "lightning";
-      packageName = "lightning";
-      version = "4.14.1";
-      src = fetchurl {
-        url = "https://registry.npmjs.org/lightning/-/lightning-4.14.1.tgz";
-        sha512 = "k8PINVBXEhrpsAM5cnxMCWVBqI1FyoAE/HbkwfWzzcEhLdshGzJEnwmi2MxhNqhTnBBZBuDgtZakCifkZVj41g==";
-      };
-    };
-    "lightning-4.5.0" = {
-      name = "lightning";
-      packageName = "lightning";
-      version = "4.5.0";
-      src = fetchurl {
-        url = "https://registry.npmjs.org/lightning/-/lightning-4.5.0.tgz";
-        sha512 = "oKH9EVKxgPIWm2f3/7vLImQAZQVP2souwAMMg5njGdCPAlekA8KH+/r+Ltuv5jd1vQigwmQMkfmdZzd4qmOI8Q==";
+        url = "https://registry.npmjs.org/lightning/-/lightning-4.14.3.tgz";
+        sha512 = "5i0XgY+PSaGmMQTuVdtnzDg0LiTp1krfH4seefFLJNFb6Hunxic00D/roybGgd9hlbqeGmGYXZ+YQpATKQtblA==";
       };
     };
     "lilconfig-2.0.4" = {
@@ -37748,103 +37595,40 @@ let
         sha512 = "04PDPqSlsqIOaaaGZ+41vq5FejI9auqTInicFRndCBgE3bXG8D6W1I+mWhk+1nqbHmyhla/6BUrd5OSiHwKRXw==";
       };
     };
-    "ln-accounting-5.0.3" = {
+    "ln-accounting-5.0.5" = {
       name = "ln-accounting";
       packageName = "ln-accounting";
-      version = "5.0.3";
-      src = fetchurl {
-        url = "https://registry.npmjs.org/ln-accounting/-/ln-accounting-5.0.3.tgz";
-        sha512 = "C6aYABDRKoNLIooap5FZxvPFVcQjLYuHkbg5vTQHhydBMje8M/e8ZtHXWQNC3cC42W6dE7Nrdh1cCg1cYhNp6g==";
-      };
-    };
-    "ln-accounting-5.0.4" = {
-      name = "ln-accounting";
-      packageName = "ln-accounting";
-      version = "5.0.4";
-      src = fetchurl {
-        url = "https://registry.npmjs.org/ln-accounting/-/ln-accounting-5.0.4.tgz";
-        sha512 = "28hggeYTXHim0d6g65c1PiHoKKV3cVXApBEui9b7WXeo+FumGVTcZTJ2g6Ojed45GrNK9I9WBECVW3X/YKVMuA==";
-      };
-    };
-    "ln-service-52.0.3" = {
-      name = "ln-service";
-      packageName = "ln-service";
-      version = "52.0.3";
-      src = fetchurl {
-        url = "https://registry.npmjs.org/ln-service/-/ln-service-52.0.3.tgz";
-        sha512 = "upswAJU9Mrfh3l+q46rvmRu8Pf7iYR2vkKyq16dgiBgxKw7fzvI8aL2Xi0xrtyoRUOUODOyEzO7/MRRhNKcvMA==";
-      };
-    };
-    "ln-service-52.14.1" = {
-      name = "ln-service";
-      packageName = "ln-service";
-      version = "52.14.1";
-      src = fetchurl {
-        url = "https://registry.npmjs.org/ln-service/-/ln-service-52.14.1.tgz";
-        sha512 = "Q+dDt1MM6HwcEYrq4BZ2bISYyUkrg44HS7YOKAzzPif+UC/fzsYfUmqjHhb3EhNq9Err14NbfcE/qQgbWZjalw==";
-      };
-    };
-    "ln-service-52.14.2" = {
-      name = "ln-service";
-      packageName = "ln-service";
-      version = "52.14.2";
-      src = fetchurl {
-        url = "https://registry.npmjs.org/ln-service/-/ln-service-52.14.2.tgz";
-        sha512 = "Fd48a8g26I4Bz9HR50PjSpXWPryiZTfy57v3oRaBlZdZIpiwoyYRc8Bod25lvJeq0aKwsSl87TQjTqXDF+eXeA==";
-      };
-    };
-    "ln-service-52.14.3" = {
-      name = "ln-service";
-      packageName = "ln-service";
-      version = "52.14.3";
-      src = fetchurl {
-        url = "https://registry.npmjs.org/ln-service/-/ln-service-52.14.3.tgz";
-        sha512 = "pRzU5i1aG9tn5bjH9vtS2/IngL3ZFmSKNdbLuw1QDvUE0VTkethL2hST7cJCNFpiPftuM65eNtT10woBXgYBfQ==";
-      };
-    };
-    "ln-service-52.15.0" = {
-      name = "ln-service";
-      packageName = "ln-service";
-      version = "52.15.0";
+      version = "5.0.5";
       src = fetchurl {
-        url = "https://registry.npmjs.org/ln-service/-/ln-service-52.15.0.tgz";
-        sha512 = "7HjeyEMrcIGP9Q6LdRyVD7qFWu+gQbWkwuOpnFJYoodKsLqhWFykAZ7wS2OjXlvw/8+/ASQcxe5o2gVm501lLw==";
+        url = "https://registry.npmjs.org/ln-accounting/-/ln-accounting-5.0.5.tgz";
+        sha512 = "WPAdlGE9byTrL79U4PrSV19fbOCmvWlRlGydt52qPy6CSrY1xkGe2s736ge3tjwNmcFDf4XSrxq7xn/oyF658w==";
       };
     };
-    "ln-service-52.4.0" = {
+    "ln-service-52.16.0" = {
       name = "ln-service";
       packageName = "ln-service";
-      version = "52.4.0";
+      version = "52.16.0";
       src = fetchurl {
-        url = "https://registry.npmjs.org/ln-service/-/ln-service-52.4.0.tgz";
-        sha512 = "8fKd/Px3c57CyjmL5CRY88MmVQ2cBkz2kB/VB5SEThzqQJbwDz0nVCOE9T5+ZV7t3TSAuonPwuJJxaoCJCrRHA==";
+        url = "https://registry.npmjs.org/ln-service/-/ln-service-52.16.0.tgz";
+        sha512 = "20ZIPPyGI4odh/Jxq6Lawtc+Zx7MkPuxnn34TuhZpM6ppwVbSGJSuJPctLrhZvWdaYYeboz3BITiqI/o4KvChQ==";
       };
     };
-    "ln-sync-2.1.0" = {
+    "ln-sync-3.0.1" = {
       name = "ln-sync";
       packageName = "ln-sync";
-      version = "2.1.0";
-      src = fetchurl {
-        url = "https://registry.npmjs.org/ln-sync/-/ln-sync-2.1.0.tgz";
-        sha512 = "5Djy5IUeM9jT6r0s6ptnaKjJZxHTQxVATYcK+Y7vdvQ4vf15sRY+sSSPqL1uYpbUWLo5hUSwLcGuLeBYgEUDlg==";
-      };
-    };
-    "ln-sync-3.0.0" = {
-      name = "ln-sync";
-      packageName = "ln-sync";
-      version = "3.0.0";
+      version = "3.0.1";
       src = fetchurl {
-        url = "https://registry.npmjs.org/ln-sync/-/ln-sync-3.0.0.tgz";
-        sha512 = "j+QGoRwJietE0LpYu/1pKXxM2EpHGFKr+9YG5jM2k7RQvKh3ND3pciNWbhGiGBDdANES9aDuy6aTA/12505ZaQ==";
+        url = "https://registry.npmjs.org/ln-sync/-/ln-sync-3.0.1.tgz";
+        sha512 = "rCH59pxjqsWrcwse8hL9FdWGMj7L3tGMTzxussOnbM2oEfj9LsvRPxrcj7+mEMhuJ+/OZ8V31jIUwCGwUTMz6w==";
       };
     };
-    "ln-telegram-3.4.0" = {
+    "ln-telegram-3.4.2" = {
       name = "ln-telegram";
       packageName = "ln-telegram";
-      version = "3.4.0";
+      version = "3.4.2";
       src = fetchurl {
-        url = "https://registry.npmjs.org/ln-telegram/-/ln-telegram-3.4.0.tgz";
-        sha512 = "Vq3wy7JrwpEVVLw1LAfkfxcN5e5Q8rWqRZOddyEcj5Hdf5J/AZea0UMDjVoNoYs8Dg9m8VCO9DjCaHQdmShFcA==";
+        url = "https://registry.npmjs.org/ln-telegram/-/ln-telegram-3.4.2.tgz";
+        sha512 = "yb3x+kFmjkEykBtUWX+zE6uhkWTDm7wEq0QkLL2tqx5y51a6KAehClX6qjnuKeFjXRzeN0D8tUI2B9RV2NjAAA==";
       };
     };
     "load-bmfont-1.4.1" = {
@@ -39792,13 +39576,13 @@ let
         sha512 = "zTU3DaZaF3Rt9rhN3uBMGQD3dD2/vFQqnvZCDv4dl5iOzq2IZQqTxu90r4E5J+nP70J3ilqVCrbho2eWaeW8Ow==";
       };
     };
-    "luxon-2.0.2" = {
+    "luxon-2.1.1" = {
       name = "luxon";
       packageName = "luxon";
-      version = "2.0.2";
+      version = "2.1.1";
       src = fetchurl {
-        url = "https://registry.npmjs.org/luxon/-/luxon-2.0.2.tgz";
-        sha512 = "ZRioYLCgRHrtTORaZX1mx+jtxKtKuI5ZDvHNAmqpUzGqSrR+tL4FVLn/CUGMA3h0+AKD1MAxGI5GnCqR5txNqg==";
+        url = "https://registry.npmjs.org/luxon/-/luxon-2.1.1.tgz";
+        sha512 = "6VQVNw7+kQu3hL1ZH5GyOhnk8uZm21xS7XJ/6vDZaFNcb62dpFDKcH8TI5NkoZOdMRxr7af7aYGrJlE/Wv0i1w==";
       };
     };
     "lzma-native-8.0.1" = {
@@ -40674,13 +40458,13 @@ let
         sha512 = "2hkTXtYYnr+NubD/g6KGBS/0mFmBcifAsI0yIWRiRo0PjVs6SSOSOdtzbp6kSGnShDN6G5aWZpKQ2lWRy27mWQ==";
       };
     };
-    "mdast-util-from-markdown-1.0.4" = {
+    "mdast-util-from-markdown-1.1.0" = {
       name = "mdast-util-from-markdown";
       packageName = "mdast-util-from-markdown";
-      version = "1.0.4";
+      version = "1.1.0";
       src = fetchurl {
-        url = "https://registry.npmjs.org/mdast-util-from-markdown/-/mdast-util-from-markdown-1.0.4.tgz";
-        sha512 = "BlL42o885QO+6o43ceoc6KBdp/bi9oYyamj0hUbeu730yhP1WDC7m2XYSBfmQkOb0TdoHSAJ3de3SMqse69u+g==";
+        url = "https://registry.npmjs.org/mdast-util-from-markdown/-/mdast-util-from-markdown-1.1.0.tgz";
+        sha512 = "Mex7IIeIKRpGYNNywpxTfPhfFBTxBL5IVacPMU6GjYF+EkIvy++19cBgxVFyHVd2JpC/chG2IKGqZLffoo7Q1g==";
       };
     };
     "mdast-util-frontmatter-0.2.0" = {
@@ -40827,13 +40611,13 @@ let
         sha512 = "RDLRkBFmBKCJl6/fQdxxKL2BqNtoPFoNBmQAlj5ZNKOijIWRKjdhPkeufsUOaexLj+78mhJc+L7d1MYka8/LdQ==";
       };
     };
-    "mdast-util-mdx-jsx-1.1.1" = {
+    "mdast-util-mdx-jsx-1.1.2" = {
       name = "mdast-util-mdx-jsx";
       packageName = "mdast-util-mdx-jsx";
-      version = "1.1.1";
+      version = "1.1.2";
       src = fetchurl {
-        url = "https://registry.npmjs.org/mdast-util-mdx-jsx/-/mdast-util-mdx-jsx-1.1.1.tgz";
-        sha512 = "C4W4hXmagipaeMwi5O8y+lVWE4qP2MDxfKlIh0lZN6MZWSPpQTK5RPwKBH4DdYHorgjbV2rKk84rNWlRtvoZCg==";
+        url = "https://registry.npmjs.org/mdast-util-mdx-jsx/-/mdast-util-mdx-jsx-1.1.2.tgz";
+        sha512 = "1/bDUZvPGNVxiAjrVsehMZTaNomihpbIMoMr8/UcAQ4h7itDFhN93LtO9XzQPlEM+CMueCoRYGQfl7N+5R+8Mg==";
       };
     };
     "mdast-util-mdxjs-esm-1.1.1" = {
@@ -46671,22 +46455,22 @@ let
         sha512 = "0CWcCECdMVc2Rw3U5w9ZjqX6ga6ubk1xDVKxtBQPK7wis/0F2r9T6k4ydGYhecl7YUBxBVxhL5oisPsNxAPe2g==";
       };
     };
-    "ot-builder-1.3.0" = {
+    "ot-builder-1.3.1" = {
       name = "ot-builder";
       packageName = "ot-builder";
-      version = "1.3.0";
+      version = "1.3.1";
       src = fetchurl {
-        url = "https://registry.npmjs.org/ot-builder/-/ot-builder-1.3.0.tgz";
-        sha512 = "FPUhp3BlpGYtjIwngN+7onKCKKR659LO8qajLzJQF48s7EAvqt2JxRZyLesWm9CgI6v0LS+CPyy8MrdKpxmn4Q==";
+        url = "https://registry.npmjs.org/ot-builder/-/ot-builder-1.3.1.tgz";
+        sha512 = "D/E2rbNPKGOOyodYEbDEn0nKcPraDuZvIpCPkTeP80+hAxrrhdv2XGE97SGT33pr23EbOiWTJ71gW62KADLmCw==";
       };
     };
-    "otb-ttc-bundle-1.3.0" = {
+    "otb-ttc-bundle-1.3.1" = {
       name = "otb-ttc-bundle";
       packageName = "otb-ttc-bundle";
-      version = "1.3.0";
+      version = "1.3.1";
       src = fetchurl {
-        url = "https://registry.npmjs.org/otb-ttc-bundle/-/otb-ttc-bundle-1.3.0.tgz";
-        sha512 = "bb+46cdq0mvvf97Sx4llGxAuzkO7awX4+vdJZFEYFgeu40yHWUSEQBsWRgdsk6//jJ3oIiMiYZOq+qQcz/Wsww==";
+        url = "https://registry.npmjs.org/otb-ttc-bundle/-/otb-ttc-bundle-1.3.1.tgz";
+        sha512 = "OMtFR7CuG6f3Q+Wl1burzRK2Zet2QjlODbUcyy/0GJTFsmz72tWIKNa6rvzcYo7djldeLPy6uzBqGAFwtMJZtw==";
       };
     };
     "ow-0.21.0" = {
@@ -47292,13 +47076,13 @@ let
         sha1 = "ad1f22ce1bf0fdc0d6ddd908af17f351a404b8ac";
       };
     };
-    "paid-services-3.1.1" = {
+    "paid-services-3.1.2" = {
       name = "paid-services";
       packageName = "paid-services";
-      version = "3.1.1";
+      version = "3.1.2";
       src = fetchurl {
-        url = "https://registry.npmjs.org/paid-services/-/paid-services-3.1.1.tgz";
-        sha512 = "wYWxZX9iCzA8T1baYHXl7fUSWhpDQ9AQvnlyUnSv+oQpLIYASPfPQmk4oPKfUuYBOZpgd+y3guxFt2ZF7MzPbQ==";
+        url = "https://registry.npmjs.org/paid-services/-/paid-services-3.1.2.tgz";
+        sha512 = "aVjouLGNT4q45PnBt0WoDJBHA6TVG/lQwKgcZAe9EDYOzjWfHonQK7zcN8tB6wZY8kb0FUHXDdfg4oQbR3LQXQ==";
       };
     };
     "pako-0.2.9" = {
@@ -50461,13 +50245,13 @@ let
         sha512 = "99PZ5+RU4gqiTfK5ZDMDkZtn6eL4WlKfFyVJV7lFQvH3iGmQ85DqMTOdxorERO26LHkevR2qsxnHp0x/2UDJPA==";
       };
     };
-    "probing-2.0.0" = {
+    "probing-2.0.1" = {
       name = "probing";
       packageName = "probing";
-      version = "2.0.0";
+      version = "2.0.1";
       src = fetchurl {
-        url = "https://registry.npmjs.org/probing/-/probing-2.0.0.tgz";
-        sha512 = "FtIdFZPzV4CZTdR6ZFAidXj0AvN0zFkV74MM31UzVvaFac06ODyz8sK4rk2qFFonJNNiF7o7SrRQ1gYVXXpCMA==";
+        url = "https://registry.npmjs.org/probing/-/probing-2.0.1.tgz";
+        sha512 = "kkoAQ/oqf7FKvdyZlJF28Be5DeNnaGhCC7JWhWG16yJ9xV2RtTFLVKPQ0SgtXKSB90soghCLUYG4ToogAw4yXA==";
       };
     };
     "proc-log-1.0.0" = {
@@ -50857,13 +50641,13 @@ let
         sha512 = "YUHSPk+A30YPv+0Qf8i9Mbfe/C0hdPXk1s1jPVToV8pk8BQtpw10ct89Eo7OWkutrwqvT0eicAxlOg3dOAu8JA==";
       };
     };
-    "property-information-6.1.0" = {
+    "property-information-6.1.1" = {
       name = "property-information";
       packageName = "property-information";
-      version = "6.1.0";
+      version = "6.1.1";
       src = fetchurl {
-        url = "https://registry.npmjs.org/property-information/-/property-information-6.1.0.tgz";
-        sha512 = "aTSKXRnBlDpqo6cHVuZ88oaW1XGjABV10cV8RhK7AwBRjX+/D/LqspUF9f+TFSprZwXAsdJhx3KaJCdj8xZygw==";
+        url = "https://registry.npmjs.org/property-information/-/property-information-6.1.1.tgz";
+        sha512 = "hrzC564QIl0r0vy4l6MvRLhafmUowhO/O3KgVSoXIbbA2Sz4j8HGpJc6T2cubRVwMwpdiG/vKGfhT4IixmKN9w==";
       };
     };
     "proto-list-1.2.4" = {
@@ -52036,13 +51820,13 @@ let
         sha1 = "15931d3cd967ade52206f523aa7331aef7d43af7";
       };
     };
-    "pyright-1.1.186" = {
+    "pyright-1.1.187" = {
       name = "pyright";
       packageName = "pyright";
-      version = "1.1.186";
+      version = "1.1.187";
       src = fetchurl {
-        url = "https://registry.npmjs.org/pyright/-/pyright-1.1.186.tgz";
-        sha512 = "W5Ke8Lqop4HpabSMOTWRd6bRQx1i+PTAHENoa5RQHMsGV50y8WwmNOGcxeFixdz64UfXPO2Ye2XoR5wEz3JU8w==";
+        url = "https://registry.npmjs.org/pyright/-/pyright-1.1.187.tgz";
+        sha512 = "g3M7FoNH1HiCmOK0c6Y7c4KdUSqwDyuUQKiU11onzHT17ZHLpcLo7drDBEnBREUSlG30FpxRKFHqk0doo90Yyg==";
       };
     };
     "q-0.9.7" = {
@@ -59848,13 +59632,13 @@ let
         sha512 = "zZ/Q1M+9ZWlrchgh4QauD/MEUFa6eC6H6FYq6T8Of/y82JqsQBLwN6YlzbO09evE7Rx6x0oliXDCnQSjwGwQRA==";
       };
     };
-    "sscaff-1.2.125" = {
+    "sscaff-1.2.127" = {
       name = "sscaff";
       packageName = "sscaff";
-      version = "1.2.125";
+      version = "1.2.127";
       src = fetchurl {
-        url = "https://registry.npmjs.org/sscaff/-/sscaff-1.2.125.tgz";
-        sha512 = "RSlu5c9aD7+PvFVprE/NEqNs94gRqO5vXlzpXLfY6P8G9q65cXuEmjZUTT8x4D2ee93ILfrk/SKDfjGnCjazTw==";
+        url = "https://registry.npmjs.org/sscaff/-/sscaff-1.2.127.tgz";
+        sha512 = "lmfLzIKLeolLAujyn2yNcUkg2ia31j7NHVgGEiIe+YqhYomSXzjQxM/k1G0cNvMYNPWvkBakS4Um/ppe2/Zrog==";
       };
     };
     "ssh-config-1.1.6" = {
@@ -61900,13 +61684,13 @@ let
         sha512 = "33+lQwlLxXoxy0o9WLOgw8OjbXeS3Jv+pSl+nxKc2AOClBI28HsdRPpH0u9Xa9OVjHLT9vonnOMw1ug7YXI0dA==";
       };
     };
-    "systeminformation-5.9.11" = {
+    "systeminformation-5.9.12" = {
       name = "systeminformation";
       packageName = "systeminformation";
-      version = "5.9.11";
+      version = "5.9.12";
       src = fetchurl {
-        url = "https://registry.npmjs.org/systeminformation/-/systeminformation-5.9.11.tgz";
-        sha512 = "lvNC6ZpIyVJAlYeug/QH0N6L59iX1/YqxdXjNbemGlhI43FSd4fHFr+DyIlpKjSlzawR/1W3YwrTYuUNai1N5A==";
+        url = "https://registry.npmjs.org/systeminformation/-/systeminformation-5.9.12.tgz";
+        sha512 = "9tCCSA5ChSWBadJrrs7GYSvCBt9oKeqBAp0tv4FaeAIrYjIJ4gxrkFc+2xdMrJd8HEGKBMD2TSTMsXhmn+dBtw==";
       };
     };
     "sywac-1.3.0" = {
@@ -61954,15 +61738,6 @@ let
         sha512 = "wmEc8m4fjnob4gt5riFRtTu/6+4rSe12TpAELNSqHMfF3IqnA+CH37USM6/YR3qRZv7e56kAEAtd6nKZaxe0Ug==";
       };
     };
-    "table-6.7.2" = {
-      name = "table";
-      packageName = "table";
-      version = "6.7.2";
-      src = fetchurl {
-        url = "https://registry.npmjs.org/table/-/table-6.7.2.tgz";
-        sha512 = "UFZK67uvyNivLeQbVtkiUs8Uuuxv24aSL4/Vil2PJVtMgU8Lx0CYkP12uCGa3kjyQzOSgV1+z9Wkb82fCGsO0g==";
-      };
-    };
     "table-6.7.3" = {
       name = "table";
       packageName = "table";
@@ -67779,15 +67554,6 @@ let
         sha512 = "IHliMEEYSY0tJjJt0ECb8ESx/nRXpoy9kN42WVQXgaqGyizFAf3jibSiezDQTrrY7f3kywXggCU+kkJEM+OLZQ==";
       };
     };
-    "vscode-json-languageservice-4.1.9" = {
-      name = "vscode-json-languageservice";
-      packageName = "vscode-json-languageservice";
-      version = "4.1.9";
-      src = fetchurl {
-        url = "https://registry.npmjs.org/vscode-json-languageservice/-/vscode-json-languageservice-4.1.9.tgz";
-        sha512 = "kxNHitUy2fCxmP6vAp0SRLrUSuecUYzzxlC+85cC3jJlFHWmvtCJOzikC+kcUnIdls9fQSB8n0yHs8Sl6taxJw==";
-      };
-    };
     "vscode-jsonrpc-3.5.0" = {
       name = "vscode-jsonrpc";
       packageName = "vscode-jsonrpc";
@@ -69795,24 +69561,6 @@ let
         sha512 = "BAkMFcAzl8as1G/hArkxOxq3G7pjUqQ3gzYbLL0/5zNkph70e+lCoxBGnm6AW1+/aiNeV4fnKqZ8m4GZewmH2w==";
       };
     };
-    "ws-8.2.0" = {
-      name = "ws";
-      packageName = "ws";
-      version = "8.2.0";
-      src = fetchurl {
-        url = "https://registry.npmjs.org/ws/-/ws-8.2.0.tgz";
-        sha512 = "uYhVJ/m9oXwEI04iIVmgLmugh2qrZihkywG9y5FfZV2ATeLIzHf93qs+tUNqlttbQK957/VX3mtwAS+UfIwA4g==";
-      };
-    };
-    "ws-8.2.2" = {
-      name = "ws";
-      packageName = "ws";
-      version = "8.2.2";
-      src = fetchurl {
-        url = "https://registry.npmjs.org/ws/-/ws-8.2.2.tgz";
-        sha512 = "Q6B6H2oc8QY3llc3cB8kVmQ6pnJWVQbP7Q5algTcIxx7YEpc0oU4NBVHlztA7Ekzfhw2r0rPducMUiCGWKQRzw==";
-      };
-    };
     "ws-8.2.3" = {
       name = "ws";
       packageName = "ws";
@@ -73632,7 +73380,7 @@ in
       sources."bl-4.1.0"
       sources."brace-expansion-1.1.11"
       sources."braces-3.0.2"
-      sources."browserslist-4.17.6"
+      sources."browserslist-4.18.0"
       sources."buffer-5.7.1"
       sources."buffer-from-1.1.2"
       sources."callsites-3.1.0"
@@ -73655,7 +73403,7 @@ in
       sources."cross-spawn-7.0.3"
       sources."deepmerge-4.2.2"
       sources."defaults-1.0.3"
-      sources."electron-to-chromium-1.3.895"
+      sources."electron-to-chromium-1.3.896"
       sources."emoji-regex-8.0.0"
       sources."end-of-stream-1.4.4"
       (sources."enhanced-resolve-5.8.3" // {
@@ -74250,7 +73998,7 @@ in
       })
       sources."brace-expansion-1.1.11"
       sources."braces-2.3.2"
-      sources."browserslist-4.17.6"
+      sources."browserslist-4.18.0"
       sources."buffer-5.7.1"
       sources."buffer-alloc-1.2.0"
       sources."buffer-alloc-unsafe-1.1.0"
@@ -74397,7 +74145,7 @@ in
       sources."ecc-jsbn-0.1.2"
       sources."ee-first-1.1.1"
       sources."ejs-2.7.4"
-      sources."electron-to-chromium-1.3.895"
+      sources."electron-to-chromium-1.3.896"
       sources."emoji-regex-8.0.0"
       sources."encodeurl-1.0.2"
       sources."end-of-stream-1.4.4"
@@ -75586,7 +75334,7 @@ in
           sources."escape-string-regexp-5.0.0"
         ];
       })
-      sources."mdast-util-from-markdown-1.0.4"
+      sources."mdast-util-from-markdown-1.1.0"
       sources."mdast-util-frontmatter-1.0.0"
       sources."mdast-util-gfm-2.0.0"
       sources."mdast-util-gfm-autolink-literal-1.0.2"
@@ -75596,7 +75344,7 @@ in
       sources."mdast-util-gfm-task-list-item-1.0.0"
       sources."mdast-util-mdx-1.1.0"
       sources."mdast-util-mdx-expression-1.1.1"
-      sources."mdast-util-mdx-jsx-1.1.1"
+      sources."mdast-util-mdx-jsx-1.1.2"
       sources."mdast-util-mdxjs-esm-1.1.1"
       sources."mdast-util-to-markdown-1.2.4"
       sources."mdast-util-to-nlcst-5.2.1"
@@ -75681,7 +75429,7 @@ in
       sources."pluralize-8.0.0"
       sources."prepend-http-2.0.0"
       sources."process-nextick-args-1.0.7"
-      sources."property-information-6.1.0"
+      sources."property-information-6.1.1"
       sources."pump-1.0.3"
       sources."pump-chain-1.0.0"
       sources."pupa-2.1.1"
@@ -75894,7 +75642,7 @@ in
       sources."async-3.2.2"
       sources."balanced-match-1.0.2"
       sources."brace-expansion-1.1.11"
-      sources."browserslist-4.17.6"
+      sources."browserslist-4.18.0"
       sources."caniuse-lite-1.0.30001280"
       sources."chalk-2.4.2"
       sources."color-convert-1.9.3"
@@ -75905,7 +75653,7 @@ in
       sources."convert-source-map-1.8.0"
       sources."debug-4.3.2"
       sources."ejs-3.1.6"
-      sources."electron-to-chromium-1.3.895"
+      sources."electron-to-chromium-1.3.896"
       sources."ensure-posix-path-1.1.1"
       sources."escalade-3.1.1"
       sources."escape-string-regexp-1.0.5"
@@ -76034,9 +75782,9 @@ in
       sha512 = "7FdJ1ONtwzV1G43GDD0kpVMn/qbiNqyOPMFTX5nRffI+7vgWoFEc6DcXOxHJxrWNDXrZh18eDsZjvZGUljSRGA==";
     };
     dependencies = [
-      sources."browserslist-4.17.6"
+      sources."browserslist-4.18.0"
       sources."caniuse-lite-1.0.30001280"
-      sources."electron-to-chromium-1.3.895"
+      sources."electron-to-chromium-1.3.896"
       sources."escalade-3.1.1"
       sources."fraction.js-4.1.2"
       sources."node-releases-2.0.1"
@@ -76071,7 +75819,7 @@ in
       sources."ansi-regex-5.0.1"
       sources."ansi-styles-4.3.0"
       sources."ast-types-0.13.4"
-      (sources."aws-sdk-2.1027.0" // {
+      (sources."aws-sdk-2.1028.0" // {
         dependencies = [
           sources."uuid-3.3.2"
         ];
@@ -76692,20 +76440,16 @@ in
   balanceofsatoshis = nodeEnv.buildNodePackage {
     name = "balanceofsatoshis";
     packageName = "balanceofsatoshis";
-    version = "11.10.0";
+    version = "11.11.0";
     src = fetchurl {
-      url = "https://registry.npmjs.org/balanceofsatoshis/-/balanceofsatoshis-11.10.0.tgz";
-      sha512 = "PJeibrVjtgeG/62w+QFw0bqxZj8FaRmRKHai5wewC3MAO1fxLDcIrTJP7jADRpC5O9ALzpO0yvtu5DvG76iK8A==";
+      url = "https://registry.npmjs.org/balanceofsatoshis/-/balanceofsatoshis-11.11.0.tgz";
+      sha512 = "jmJjvAB00rF+zKthCDzCOIz8IxJah2cjgcBHSjLqgV7AYbyyDEUNiFZhSlymEfmGc2pJI2/JhetYEVu9PpDl3Q==";
     };
     dependencies = [
       sources."@alexbosworth/html2unicode-1.1.5"
       sources."@alexbosworth/node-fetch-2.6.2"
       sources."@alexbosworth/saxophone-0.6.2"
-      (sources."@grpc/grpc-js-1.4.2" // {
-        dependencies = [
-          sources."@types/node-16.11.7"
-        ];
-      })
+      sources."@grpc/grpc-js-1.4.4"
       sources."@grpc/proto-loader-0.6.6"
       sources."@handsontable/formulajs-2.0.2"
       sources."@mitmaro/errors-1.0.0"
@@ -76729,7 +76473,7 @@ in
       sources."@types/express-serve-static-core-4.17.25"
       sources."@types/long-4.0.1"
       sources."@types/mime-1.3.2"
-      sources."@types/node-10.12.18"
+      sources."@types/node-16.11.7"
       sources."@types/qs-6.9.7"
       sources."@types/range-parser-1.2.4"
       sources."@types/request-2.48.7"
@@ -76738,7 +76482,7 @@ in
       sources."@types/ws-8.2.0"
       sources."abort-controller-3.0.0"
       sources."accepts-1.3.7"
-      sources."ajv-8.7.1"
+      sources."ajv-8.8.0"
       sources."ansi-0.3.1"
       (sources."ansi-align-3.0.1" // {
         dependencies = [
@@ -76771,31 +76515,27 @@ in
           sources."safe-buffer-5.1.2"
         ];
       })
-      sources."bech32-1.1.4"
+      sources."bech32-2.0.0"
       sources."bessel-1.0.2"
       sources."bindings-1.5.0"
       sources."bip174-2.0.1"
-      sources."bip32-2.0.6"
+      (sources."bip32-2.0.6" // {
+        dependencies = [
+          sources."@types/node-10.12.18"
+        ];
+      })
       sources."bip65-1.0.3"
       sources."bip66-1.1.5"
       sources."bip68-1.0.4"
       sources."bitcoin-ops-1.4.1"
-      sources."bitcoinjs-lib-5.2.0"
+      sources."bitcoinjs-lib-6.0.0"
       sources."bl-4.1.0"
       sources."bluebird-3.7.2"
-      sources."bn.js-4.12.0"
+      sources."bn.js-5.2.0"
       sources."body-parser-1.19.0"
-      (sources."bolt01-1.2.3" // {
-        dependencies = [
-          sources."bn.js-5.2.0"
-        ];
-      })
-      sources."bolt03-1.2.11"
-      (sources."bolt07-1.7.4" // {
-        dependencies = [
-          sources."bn.js-5.2.0"
-        ];
-      })
+      sources."bolt01-1.2.3"
+      sources."bolt03-1.2.12"
+      sources."bolt07-1.7.4"
       sources."bolt09-0.2.0"
       (sources."boxen-5.1.2" // {
         dependencies = [
@@ -76899,8 +76639,13 @@ in
       sources."destroy-1.0.4"
       sources."dot-prop-5.3.0"
       sources."duplexer3-0.1.4"
+      sources."ecpair-1.0.1"
       sources."ee-first-1.1.1"
-      sources."elliptic-6.5.4"
+      (sources."elliptic-6.5.4" // {
+        dependencies = [
+          sources."bn.js-4.12.0"
+        ];
+      })
       sources."emoji-regex-8.0.0"
       sources."encodeurl-1.0.2"
       sources."end-of-stream-1.4.4"
@@ -76931,14 +76676,7 @@ in
       sources."get-caller-file-2.0.5"
       sources."get-stream-4.1.0"
       sources."global-dirs-3.0.0"
-      (sources."goldengate-10.4.1" // {
-        dependencies = [
-          sources."bech32-2.0.0"
-          sources."bn.js-5.2.0"
-          sources."cbor-8.0.2"
-          sources."ln-service-52.14.3"
-        ];
-      })
+      sources."goldengate-10.4.2"
       sources."got-9.6.0"
       sources."graceful-fs-4.2.8"
       (sources."has-ansi-2.0.0" // {
@@ -76985,12 +76723,7 @@ in
           sources."tmp-0.0.33"
         ];
       })
-      (sources."invoices-2.0.1" // {
-        dependencies = [
-          sources."bech32-2.0.0"
-          sources."bn.js-5.2.0"
-        ];
-      })
+      sources."invoices-2.0.2"
       sources."ipaddr.js-1.9.1"
       sources."is-accessor-descriptor-1.0.0"
       sources."is-buffer-1.1.6"
@@ -77022,121 +76755,45 @@ in
       sources."keyv-3.1.0"
       sources."kind-of-6.0.3"
       sources."latest-version-5.1.0"
-      (sources."lightning-4.13.1" // {
-        dependencies = [
-          sources."@types/node-16.11.6"
-          sources."bn.js-5.2.0"
-          sources."cbor-8.0.2"
-        ];
-      })
-      (sources."ln-accounting-5.0.4" // {
-        dependencies = [
-          sources."ln-service-52.14.3"
-        ];
-      })
-      (sources."ln-service-52.15.0" // {
-        dependencies = [
-          sources."@grpc/grpc-js-1.4.4"
-          sources."@types/node-16.11.7"
-          sources."bn.js-5.2.0"
-          sources."lightning-4.14.1"
-        ];
-      })
-      (sources."ln-sync-3.0.0" // {
+      (sources."lightning-4.14.3" // {
         dependencies = [
-          sources."cbor-8.0.2"
-        ];
-      })
-      (sources."ln-telegram-3.4.0" // {
-        dependencies = [
-          sources."@grpc/grpc-js-1.3.7"
-          sources."@grpc/proto-loader-0.6.4"
-          sources."@types/node-16.11.7"
-          sources."@types/ws-7.4.7"
-          sources."ansi-regex-5.0.1"
-          sources."bech32-2.0.0"
-          sources."bn.js-5.2.0"
-          sources."bolt07-1.7.3"
-          sources."bolt09-0.1.5"
-          sources."cbor-8.0.0"
-          (sources."goldengate-10.4.0" // {
+          (sources."invoices-2.0.1" // {
             dependencies = [
-              sources."async-3.2.1"
-              (sources."asyncjs-util-1.2.6" // {
+              (sources."bitcoinjs-lib-5.2.0" // {
                 dependencies = [
-                  sources."async-3.2.0"
+                  sources."bech32-1.1.4"
                 ];
               })
-              sources."ln-service-52.0.3"
             ];
           })
-          sources."invoices-2.0.0"
-          sources."is-fullwidth-code-point-3.0.0"
-          (sources."lightning-4.1.3" // {
-            dependencies = [
-              sources."@types/node-16.7.3"
-              sources."async-3.2.1"
-              (sources."asyncjs-util-1.2.6" // {
-                dependencies = [
-                  sources."async-3.2.0"
-                ];
-              })
-            ];
-          })
-          (sources."ln-accounting-5.0.3" // {
+        ];
+      })
+      sources."ln-accounting-5.0.5"
+      sources."ln-service-52.16.0"
+      (sources."ln-sync-3.0.1" // {
+        dependencies = [
+          sources."bech32-1.1.4"
+          (sources."invoices-2.0.1" // {
             dependencies = [
-              sources."@grpc/proto-loader-0.6.5"
-              sources."@types/node-16.9.1"
-              sources."async-3.2.1"
-              (sources."asyncjs-util-1.2.6" // {
+              sources."bech32-2.0.0"
+              (sources."bitcoinjs-lib-5.2.0" // {
                 dependencies = [
-                  sources."async-3.2.0"
+                  sources."bech32-1.1.4"
                 ];
               })
-              sources."lightning-4.5.0"
-              sources."ln-service-52.4.0"
-              sources."ws-8.2.2"
-            ];
-          })
-          (sources."ln-service-52.14.2" // {
-            dependencies = [
-              sources."@grpc/grpc-js-1.4.2"
-              sources."@grpc/proto-loader-0.6.6"
-              sources."@types/node-16.11.6"
-              sources."@types/ws-8.2.0"
-              sources."bolt07-1.7.4"
-              sources."bolt09-0.2.0"
-              sources."cbor-8.0.2"
-              sources."invoices-2.0.1"
-              sources."lightning-4.12.2"
-              sources."ws-8.2.3"
             ];
           })
-          (sources."ln-sync-2.1.0" // {
+          (sources."lightning-4.13.3" // {
             dependencies = [
-              sources."@grpc/proto-loader-0.6.5"
-              sources."@types/node-16.10.4"
-              sources."@types/ws-8.2.0"
-              sources."async-3.2.1"
-              (sources."asyncjs-util-1.2.6" // {
-                dependencies = [
-                  sources."async-3.2.0"
-                ];
-              })
-              sources."bolt09-0.2.0"
+              sources."bitcoinjs-lib-5.2.0"
               sources."cbor-8.0.2"
-              sources."lightning-4.10.7"
             ];
           })
-          sources."string-width-4.2.3"
-          sources."strip-ansi-6.0.1"
-          sources."table-6.7.2"
-          sources."ws-8.2.0"
         ];
       })
+      sources."ln-telegram-3.4.2"
       sources."lodash-4.17.21"
       sources."lodash.camelcase-4.3.0"
-      sources."lodash.clonedeep-4.5.0"
       sources."lodash.difference-4.5.0"
       sources."lodash.get-4.4.2"
       sources."lodash.pad-4.5.1"
@@ -77154,7 +76811,7 @@ in
       sources."long-4.0.0"
       sources."lowercase-keys-1.0.1"
       sources."lru-cache-6.0.0"
-      sources."luxon-2.0.2"
+      sources."luxon-2.1.1"
       sources."macaroon-3.0.4"
       (sources."make-dir-3.1.0" // {
         dependencies = [
@@ -77188,7 +76845,7 @@ in
       sources."nan-2.15.0"
       sources."negotiator-0.6.2"
       sources."node-addon-api-2.0.2"
-      sources."node-fetch-2.6.1"
+      sources."node-fetch-2.6.6"
       sources."node-gyp-build-4.3.0"
       sources."nofilter-3.1.0"
       sources."normalize-url-4.5.1"
@@ -77220,56 +76877,21 @@ in
           sources."semver-6.3.0"
         ];
       })
-      (sources."paid-services-3.1.1" // {
-        dependencies = [
-          sources."@types/node-16.11.6"
-          sources."bn.js-5.2.0"
-          sources."cbor-8.0.2"
-          sources."lightning-4.12.2"
-          sources."ln-service-52.14.2"
-        ];
-      })
+      sources."paid-services-3.1.2"
       sources."parseurl-1.3.3"
       sources."path-to-regexp-0.1.7"
       sources."pinkie-2.0.4"
       sources."pinkie-promise-2.0.1"
       sources."prepend-http-2.0.0"
       sources."prettyjson-1.2.1"
-      (sources."probing-2.0.0" // {
-        dependencies = [
-          sources."@types/node-16.11.6"
-          sources."bech32-2.0.0"
-          sources."bn.js-5.2.0"
-          sources."bolt09-0.1.5"
-          sources."cbor-8.0.2"
-          (sources."invoices-2.0.0" // {
-            dependencies = [
-              sources."bolt07-1.7.3"
-            ];
-          })
-          (sources."lightning-4.12.1" // {
-            dependencies = [
-              (sources."asyncjs-util-1.2.6" // {
-                dependencies = [
-                  sources."async-3.2.0"
-                ];
-              })
-              sources."bolt09-0.2.0"
-            ];
-          })
-          sources."ln-service-52.14.1"
-        ];
-      })
+      sources."probing-2.0.1"
       sources."process-nextick-args-2.0.1"
-      (sources."protobufjs-6.11.2" // {
-        dependencies = [
-          sources."@types/node-16.11.7"
-        ];
-      })
+      sources."protobufjs-6.11.2"
       sources."proxy-addr-2.0.7"
       (sources."psbt-1.1.10" // {
         dependencies = [
-          sources."bn.js-5.2.0"
+          sources."bech32-1.1.4"
+          sources."bitcoinjs-lib-5.2.0"
         ];
       })
       sources."pump-3.0.0"
@@ -77359,10 +76981,15 @@ in
       })
       sources."through-2.3.8"
       sources."tiny-emitter-2.1.0"
-      sources."tiny-secp256k1-1.1.6"
+      (sources."tiny-secp256k1-1.1.6" // {
+        dependencies = [
+          sources."bn.js-4.12.0"
+        ];
+      })
       sources."tmp-0.0.29"
       sources."to-readable-stream-1.0.0"
       sources."toidentifier-1.0.0"
+      sources."tr46-0.0.3"
       sources."truncate-utf8-bytes-1.0.2"
       sources."tslib-2.1.0"
       sources."tweetnacl-1.0.3"
@@ -77391,6 +77018,8 @@ in
       sources."varuint-bitcoin-1.1.2"
       sources."vary-1.1.2"
       sources."wcwidth-1.0.1"
+      sources."webidl-conversions-3.0.1"
+      sources."whatwg-url-5.0.0"
       (sources."widest-line-3.1.0" // {
         dependencies = [
           sources."ansi-regex-5.0.1"
@@ -79859,17 +79488,17 @@ in
   cdk8s-cli = nodeEnv.buildNodePackage {
     name = "cdk8s-cli";
     packageName = "cdk8s-cli";
-    version = "1.0.28";
+    version = "1.0.29";
     src = fetchurl {
-      url = "https://registry.npmjs.org/cdk8s-cli/-/cdk8s-cli-1.0.28.tgz";
-      sha512 = "JAcF1zh6/ZfiZCnjpjqeuTi+DfbAW9zL7gBYWqCAZMXdj1BHGsOmjXomHRHLU/fE80lFYJSYUmrjfJw+neMQ4Q==";
+      url = "https://registry.npmjs.org/cdk8s-cli/-/cdk8s-cli-1.0.29.tgz";
+      sha512 = "hvQr4muvZ5mM//MpTH7IK8bSKRl/c3s/8GXx4BghWI+noG0/O06XxaN4ZeQuIdXHuZ4/7Qi2YA6a7qgifnetyQ==";
     };
     dependencies = [
       sources."@jsii/check-node-1.43.0"
       sources."@jsii/spec-1.43.0"
       sources."@types/node-12.20.37"
       sources."@xmldom/xmldom-0.7.5"
-      sources."ajv-8.7.1"
+      sources."ajv-8.8.0"
       sources."ansi-regex-5.0.1"
       sources."ansi-styles-4.3.0"
       sources."at-least-node-1.0.0"
@@ -79877,8 +79506,8 @@ in
       sources."call-bind-1.0.2"
       sources."camelcase-6.2.0"
       sources."case-1.6.3"
-      sources."cdk8s-1.1.31"
-      sources."cdk8s-plus-22-1.0.0-beta.38"
+      sources."cdk8s-1.1.33"
+      sources."cdk8s-plus-22-1.0.0-beta.40"
       sources."chalk-4.1.2"
       sources."cliui-7.0.4"
       sources."clone-2.1.2"
@@ -79971,14 +79600,14 @@ in
           sources."yargs-16.2.0"
         ];
       })
-      (sources."jsii-srcmak-0.1.396" // {
+      (sources."jsii-srcmak-0.1.398" // {
         dependencies = [
           sources."fs-extra-9.1.0"
         ];
       })
       sources."json-schema-0.4.0"
       sources."json-schema-traverse-1.0.0"
-      sources."json2jsii-0.2.49"
+      sources."json2jsii-0.2.51"
       sources."jsonfile-6.1.0"
       sources."jsonschema-1.4.0"
       sources."locate-path-5.0.0"
@@ -80016,7 +79645,7 @@ in
       sources."snake-case-3.0.4"
       sources."sort-json-2.0.0"
       sources."spdx-license-list-6.4.0"
-      sources."sscaff-1.2.125"
+      sources."sscaff-1.2.127"
       (sources."streamroller-2.2.4" // {
         dependencies = [
           sources."date-format-2.1.0"
@@ -80436,7 +80065,7 @@ in
         ];
       })
       sources."ink-spinner-4.0.3"
-      sources."ink-text-input-4.0.1"
+      sources."ink-text-input-4.0.2"
       sources."ink-use-stdout-dimensions-1.0.5"
       sources."inquirer-8.2.0"
       sources."internal-slot-1.0.3"
@@ -80657,7 +80286,7 @@ in
       sources."sort-json-2.0.0"
       sources."source-map-0.5.7"
       sources."spdx-license-list-6.4.0"
-      sources."sscaff-1.2.125"
+      sources."sscaff-1.2.127"
       (sources."stack-utils-2.0.5" // {
         dependencies = [
           sources."escape-string-regexp-2.0.0"
@@ -81316,7 +80945,7 @@ in
       sources."ms-2.0.0"
       sources."request-light-0.4.0"
       sources."vscode-json-languageserver-1.3.4"
-      (sources."vscode-json-languageservice-4.1.9" // {
+      (sources."vscode-json-languageservice-4.1.10" // {
         dependencies = [
           sources."vscode-nls-5.0.0"
         ];
@@ -81776,7 +81405,7 @@ in
       sources."domutils-1.7.0"
       sources."dot-prop-5.3.0"
       sources."duplexer3-0.1.4"
-      sources."electron-to-chromium-1.3.895"
+      sources."electron-to-chromium-1.3.896"
       sources."emoji-regex-8.0.0"
       sources."end-of-stream-1.4.4"
       sources."enquirer-2.3.6"
@@ -82442,7 +82071,7 @@ in
       sources."svg-tags-1.0.0"
       (sources."table-6.7.3" // {
         dependencies = [
-          sources."ajv-8.7.1"
+          sources."ajv-8.8.0"
           sources."json-schema-traverse-1.0.0"
         ];
       })
@@ -82580,7 +82209,7 @@ in
       sha512 = "scmrgeDh1nXAevfgiflyDLIykXJp9q1gi6uHGViO2m7Qu/L0SGTClT3Y7pA46SFXMxeKq/f8lBvUltvPzksWXg==";
     };
     dependencies = [
-      sources."pyright-1.1.186"
+      sources."pyright-1.1.187"
     ];
     buildInputs = globalBuildInputs;
     meta = {
@@ -82767,7 +82396,7 @@ in
       sources."@types/normalize-package-data-2.4.1"
       sources."@types/parse-json-4.0.0"
       sources."@types/unist-2.0.6"
-      sources."ajv-8.7.1"
+      sources."ajv-8.8.0"
       sources."ansi-regex-5.0.1"
       sources."ansi-styles-3.2.1"
       sources."array-union-2.1.0"
@@ -82786,7 +82415,7 @@ in
         ];
       })
       sources."braces-3.0.2"
-      sources."browserslist-4.17.6"
+      sources."browserslist-4.18.0"
       sources."callsites-3.1.0"
       sources."camelcase-5.3.1"
       sources."camelcase-keys-6.2.2"
@@ -82827,7 +82456,7 @@ in
       sources."domelementtype-1.3.1"
       sources."domhandler-2.4.2"
       sources."domutils-1.7.0"
-      sources."electron-to-chromium-1.3.895"
+      sources."electron-to-chromium-1.3.896"
       sources."emoji-regex-8.0.0"
       sources."entities-1.1.2"
       sources."error-ex-1.3.2"
@@ -83214,6 +82843,24 @@ in
     bypassCache = true;
     reconstructLock = true;
   };
+  coc-ultisnips = nodeEnv.buildNodePackage {
+    name = "coc-ultisnips";
+    packageName = "coc-ultisnips";
+    version = "1.2.3";
+    src = fetchurl {
+      url = "https://registry.npmjs.org/coc-ultisnips/-/coc-ultisnips-1.2.3.tgz";
+      sha512 = "gefj80C24vZ9FTnFLWXhNC8aW9VBVQGELH0e80gAAZma/RY5FGOkzWVvtjO9vQqAVHt4TQUErybsf/en5ci82w==";
+    };
+    buildInputs = globalBuildInputs;
+    meta = {
+      description = "ultisnips source for coc.nvim";
+      homepage = "https://github.com/neoclide/coc-sources#readme";
+      license = "MIT";
+    };
+    production = true;
+    bypassCache = true;
+    reconstructLock = true;
+  };
   coc-vetur = nodeEnv.buildNodePackage {
     name = "coc-vetur";
     packageName = "coc-vetur";
@@ -83378,7 +83025,7 @@ in
       sources."supports-color-5.5.0"
       (sources."table-6.7.3" // {
         dependencies = [
-          sources."ajv-8.7.1"
+          sources."ajv-8.8.0"
           sources."json-schema-traverse-1.0.0"
         ];
       })
@@ -83784,10 +83431,10 @@ in
   concurrently = nodeEnv.buildNodePackage {
     name = "concurrently";
     packageName = "concurrently";
-    version = "6.3.0";
+    version = "6.4.0";
     src = fetchurl {
-      url = "https://registry.npmjs.org/concurrently/-/concurrently-6.3.0.tgz";
-      sha512 = "k4k1jQGHHKsfbqzkUszVf29qECBrkvBKkcPJEUDTyVR7tZd1G/JOfnst4g1sYbFvJ4UjHZisj1aWQR8yLKpGPw==";
+      url = "https://registry.npmjs.org/concurrently/-/concurrently-6.4.0.tgz";
+      sha512 = "HZ3D0RTQMH3oS4gvtYj1P+NBc6PzE2McEra6yEFcQKrUQ9HvtTGU4Dbne083F034p+LRb7kWU0tPRNvSGs1UCQ==";
     };
     dependencies = [
       sources."ansi-regex-5.0.1"
@@ -86437,7 +86084,7 @@ in
           sources."extend-shallow-2.0.1"
         ];
       })
-      sources."browserslist-4.17.6"
+      sources."browserslist-4.18.0"
       sources."buffer-crc32-0.2.13"
       sources."buffer-from-1.1.2"
       sources."cache-base-1.0.1"
@@ -86515,7 +86162,7 @@ in
       sources."duplexer3-0.1.4"
       sources."earcut-2.2.3"
       sources."electron-13.6.1"
-      sources."electron-to-chromium-1.3.895"
+      sources."electron-to-chromium-1.3.896"
       sources."emoji-js-clean-4.0.0"
       sources."emoji-mart-3.0.1"
       sources."emoji-regex-9.2.2"
@@ -87090,10 +86737,10 @@ in
   elasticdump = nodeEnv.buildNodePackage {
     name = "elasticdump";
     packageName = "elasticdump";
-    version = "6.76.0";
+    version = "6.77.0";
     src = fetchurl {
-      url = "https://registry.npmjs.org/elasticdump/-/elasticdump-6.76.0.tgz";
-      sha512 = "U9hs4hm0UzpfjHV1+SKxdH01dVxRByfkffRvnDNMIt84v94eZXhctjywAO3kqRHpq30oCXY6N6/+kKd/QM9G9A==";
+      url = "https://registry.npmjs.org/elasticdump/-/elasticdump-6.77.0.tgz";
+      sha512 = "BSll/YysODUv2VI9tdZyryWJnWWCdUox16PzfT2aHnvHD1bkJyvM55b5mOQu3gMiSBam66ZmcqBWavZi3K3AbA==";
     };
     dependencies = [
       sources."@fast-csv/format-4.3.5"
@@ -87958,7 +87605,7 @@ in
       sources."auto-bind-4.0.0"
       sources."balanced-match-1.0.2"
       sources."brace-expansion-1.1.11"
-      sources."browserslist-4.17.6"
+      sources."browserslist-4.18.0"
       sources."caller-callsite-2.0.0"
       sources."caller-path-2.0.0"
       sources."callsites-2.0.0"
@@ -87993,7 +87640,7 @@ in
         ];
       })
       sources."dot-prop-5.3.0"
-      sources."electron-to-chromium-1.3.895"
+      sources."electron-to-chromium-1.3.896"
       sources."emoji-regex-8.0.0"
       sources."emojilib-2.4.0"
       sources."end-of-stream-1.4.4"
@@ -88030,7 +87677,7 @@ in
           sources."supports-color-7.2.0"
         ];
       })
-      (sources."ink-text-input-4.0.1" // {
+      (sources."ink-text-input-4.0.2" // {
         dependencies = [
           sources."ansi-styles-4.3.0"
           sources."chalk-4.1.2"
@@ -90175,7 +89822,7 @@ in
       sources."supports-color-8.1.1"
       (sources."table-6.7.3" // {
         dependencies = [
-          sources."ajv-8.7.1"
+          sources."ajv-8.8.0"
           sources."json-schema-traverse-1.0.0"
         ];
       })
@@ -90845,7 +90492,7 @@ in
       sources."duplexify-3.7.1"
       sources."ecc-jsbn-0.1.2"
       sources."ee-first-1.1.1"
-      sources."electron-to-chromium-1.3.895"
+      sources."electron-to-chromium-1.3.896"
       (sources."elliptic-6.5.4" // {
         dependencies = [
           sources."bn.js-4.12.0"
@@ -92499,7 +92146,7 @@ in
       sources."base64-js-1.5.1"
       sources."bl-4.1.0"
       sources."brace-expansion-1.1.11"
-      sources."browserslist-4.17.6"
+      sources."browserslist-4.18.0"
       sources."buffer-5.7.1"
       sources."buffer-crc32-0.2.13"
       sources."caller-callsite-2.0.0"
@@ -92531,7 +92178,7 @@ in
       })
       sources."delay-5.0.0"
       sources."devtools-protocol-0.0.869402"
-      sources."electron-to-chromium-1.3.895"
+      sources."electron-to-chromium-1.3.896"
       sources."emoji-regex-8.0.0"
       sources."end-of-stream-1.4.4"
       sources."error-ex-1.3.2"
@@ -95201,7 +94848,7 @@ in
       sources."boxen-5.1.2"
       sources."brace-expansion-1.1.11"
       sources."braces-3.0.2"
-      sources."browserslist-4.17.6"
+      sources."browserslist-4.18.0"
       sources."bytes-3.1.0"
       sources."cacheable-lookup-5.0.4"
       (sources."cacheable-request-7.0.2" // {
@@ -95317,7 +94964,7 @@ in
       sources."dotenv-8.6.0"
       sources."duplexer3-0.1.4"
       sources."ee-first-1.1.1"
-      sources."electron-to-chromium-1.3.895"
+      sources."electron-to-chromium-1.3.896"
       sources."emoji-regex-8.0.0"
       sources."encodeurl-1.0.2"
       sources."end-of-stream-1.4.4"
@@ -95533,10 +95180,10 @@ in
       sources."markdown-escapes-1.0.4"
       sources."markdown-table-2.0.0"
       sources."mdast-util-compact-2.0.1"
-      sources."mdast-util-from-markdown-1.0.4"
+      sources."mdast-util-from-markdown-1.1.0"
       sources."mdast-util-mdx-1.1.0"
       sources."mdast-util-mdx-expression-1.1.1"
-      sources."mdast-util-mdx-jsx-1.1.1"
+      sources."mdast-util-mdx-jsx-1.1.2"
       sources."mdast-util-mdxjs-esm-1.1.1"
       (sources."mdast-util-to-markdown-1.2.4" // {
         dependencies = [
@@ -96497,7 +96144,7 @@ in
       sources."@types/minimist-1.2.2"
       sources."@types/normalize-package-data-2.4.1"
       sources."agent-base-6.0.2"
-      sources."ajv-8.7.1"
+      sources."ajv-8.8.0"
       sources."ajv-formats-2.1.1"
       sources."ansi-align-3.0.1"
       sources."ansi-escapes-4.3.2"
@@ -97921,10 +97568,10 @@ in
   gtop = nodeEnv.buildNodePackage {
     name = "gtop";
     packageName = "gtop";
-    version = "1.1.1";
+    version = "1.1.2";
     src = fetchurl {
-      url = "https://registry.npmjs.org/gtop/-/gtop-1.1.1.tgz";
-      sha512 = "5w10ZBVNHbahKpgm41YoKPVnT7hxuxBplBpvS91W7XXNC6huaRfH6BRBjMjWKMKBrZqgykHgaYW3PKu1CnY1Cg==";
+      url = "https://registry.npmjs.org/gtop/-/gtop-1.1.2.tgz";
+      sha512 = "IebcEL7sb+QBmXfAlsljGjAyMNDCa5Dt9Xx7HQvQUI1XuwSFZzivvMzS0dWIFL2TKKuF77ticbBi+Imip4vx2g==";
     };
     dependencies = [
       sources."abbrev-1.1.1"
@@ -97998,7 +97645,7 @@ in
           sources."supports-color-7.2.0"
         ];
       })
-      sources."systeminformation-5.9.11"
+      sources."systeminformation-5.9.12"
       sources."term-canvas-0.0.5"
       sources."type-fest-0.21.3"
       sources."wordwrap-0.0.3"
@@ -99201,7 +98848,7 @@ in
       sources."assert-plus-1.0.0"
       sources."async-2.6.3"
       sources."asynckit-0.4.0"
-      sources."aws-sdk-2.1027.0"
+      sources."aws-sdk-2.1028.0"
       sources."aws-sign2-0.7.0"
       sources."aws4-1.11.0"
       sources."base64-js-1.5.1"
@@ -100346,9 +99993,9 @@ in
     dependencies = [
       sources."@iarna/toml-2.2.5"
       sources."@msgpack/msgpack-2.7.1"
-      sources."@ot-builder/bin-composite-types-1.3.0"
-      sources."@ot-builder/bin-util-1.3.0"
-      (sources."@ot-builder/cli-help-shower-1.3.0" // {
+      sources."@ot-builder/bin-composite-types-1.3.1"
+      sources."@ot-builder/bin-util-1.3.1"
+      (sources."@ot-builder/cli-help-shower-1.3.1" // {
         dependencies = [
           sources."ansi-styles-4.3.0"
           sources."chalk-4.1.2"
@@ -100358,39 +100005,39 @@ in
           sources."supports-color-7.2.0"
         ];
       })
-      sources."@ot-builder/cli-proc-1.3.0"
-      sources."@ot-builder/cli-shared-1.3.0"
-      sources."@ot-builder/common-impl-1.3.0"
-      sources."@ot-builder/errors-1.3.0"
-      sources."@ot-builder/io-bin-cff-1.3.0"
-      sources."@ot-builder/io-bin-encoding-1.3.0"
-      sources."@ot-builder/io-bin-ext-private-1.3.0"
-      sources."@ot-builder/io-bin-font-1.3.0"
-      sources."@ot-builder/io-bin-glyph-store-1.3.0"
-      sources."@ot-builder/io-bin-layout-1.3.0"
-      sources."@ot-builder/io-bin-metadata-1.3.0"
-      sources."@ot-builder/io-bin-metric-1.3.0"
-      sources."@ot-builder/io-bin-name-1.3.0"
-      sources."@ot-builder/io-bin-sfnt-1.3.0"
-      sources."@ot-builder/io-bin-ttf-1.3.0"
-      sources."@ot-builder/io-bin-vtt-private-1.3.0"
-      sources."@ot-builder/ot-1.3.0"
-      sources."@ot-builder/ot-encoding-1.3.0"
-      sources."@ot-builder/ot-ext-private-1.3.0"
-      sources."@ot-builder/ot-glyphs-1.3.0"
-      sources."@ot-builder/ot-layout-1.3.0"
-      sources."@ot-builder/ot-metadata-1.3.0"
-      sources."@ot-builder/ot-name-1.3.0"
-      sources."@ot-builder/ot-sfnt-1.3.0"
-      sources."@ot-builder/ot-standard-glyph-namer-1.3.0"
-      sources."@ot-builder/ot-vtt-private-1.3.0"
-      sources."@ot-builder/prelude-1.3.0"
-      sources."@ot-builder/primitive-1.3.0"
-      sources."@ot-builder/rectify-1.3.0"
-      sources."@ot-builder/stat-glyphs-1.3.0"
-      sources."@ot-builder/trace-1.3.0"
-      sources."@ot-builder/var-store-1.3.0"
-      sources."@ot-builder/variance-1.3.0"
+      sources."@ot-builder/cli-proc-1.3.1"
+      sources."@ot-builder/cli-shared-1.3.1"
+      sources."@ot-builder/common-impl-1.3.1"
+      sources."@ot-builder/errors-1.3.1"
+      sources."@ot-builder/io-bin-cff-1.3.1"
+      sources."@ot-builder/io-bin-encoding-1.3.1"
+      sources."@ot-builder/io-bin-ext-private-1.3.1"
+      sources."@ot-builder/io-bin-font-1.3.1"
+      sources."@ot-builder/io-bin-glyph-store-1.3.1"
+      sources."@ot-builder/io-bin-layout-1.3.1"
+      sources."@ot-builder/io-bin-metadata-1.3.1"
+      sources."@ot-builder/io-bin-metric-1.3.1"
+      sources."@ot-builder/io-bin-name-1.3.1"
+      sources."@ot-builder/io-bin-sfnt-1.3.1"
+      sources."@ot-builder/io-bin-ttf-1.3.1"
+      sources."@ot-builder/io-bin-vtt-private-1.3.1"
+      sources."@ot-builder/ot-1.3.1"
+      sources."@ot-builder/ot-encoding-1.3.1"
+      sources."@ot-builder/ot-ext-private-1.3.1"
+      sources."@ot-builder/ot-glyphs-1.3.1"
+      sources."@ot-builder/ot-layout-1.3.1"
+      sources."@ot-builder/ot-metadata-1.3.1"
+      sources."@ot-builder/ot-name-1.3.1"
+      sources."@ot-builder/ot-sfnt-1.3.1"
+      sources."@ot-builder/ot-standard-glyph-namer-1.3.1"
+      sources."@ot-builder/ot-vtt-private-1.3.1"
+      sources."@ot-builder/prelude-1.3.1"
+      sources."@ot-builder/primitive-1.3.1"
+      sources."@ot-builder/rectify-1.3.1"
+      sources."@ot-builder/stat-glyphs-1.3.1"
+      sources."@ot-builder/trace-1.3.1"
+      sources."@ot-builder/var-store-1.3.1"
+      sources."@ot-builder/variance-1.3.1"
       sources."@unicode/unicode-13.0.0-1.2.1"
       sources."@xmldom/xmldom-0.7.5"
       sources."aglfn-1.0.2"
@@ -100472,8 +100119,8 @@ in
       sources."once-1.4.0"
       sources."onetime-5.1.2"
       sources."optionator-0.8.3"
-      sources."ot-builder-1.3.0"
-      sources."otb-ttc-bundle-1.3.0"
+      sources."ot-builder-1.3.1"
+      sources."otb-ttc-bundle-1.3.1"
       sources."passerror-1.1.1"
       sources."patel-0.35.1"
       sources."path-is-absolute-1.0.1"
@@ -100731,7 +100378,7 @@ in
       sources."async-mutex-0.1.4"
       sources."asynckit-0.4.0"
       sources."atob-2.1.2"
-      (sources."aws-sdk-2.1027.0" // {
+      (sources."aws-sdk-2.1028.0" // {
         dependencies = [
           sources."sax-1.2.1"
           sources."uuid-3.3.2"
@@ -102825,7 +102472,7 @@ in
           sources."ms-2.1.2"
         ];
       })
-      sources."engine.io-parser-5.0.1"
+      sources."engine.io-parser-5.0.2"
       sources."ent-2.2.0"
       sources."escalade-3.1.1"
       sources."escape-html-1.0.3"
@@ -103044,7 +102691,7 @@ in
       sources."brace-expansion-1.1.11"
       sources."browser-or-node-1.3.0"
       sources."browser-process-hrtime-1.0.0"
-      sources."browserslist-4.17.6"
+      sources."browserslist-4.18.0"
       sources."buffer-from-1.1.2"
       sources."bytes-3.1.0"
       sources."bytesish-0.4.4"
@@ -103100,7 +102747,7 @@ in
       })
       sources."dotenv-8.6.0"
       sources."ee-first-1.1.1"
-      sources."electron-to-chromium-1.3.895"
+      sources."electron-to-chromium-1.3.896"
       sources."emoji-regex-8.0.0"
       sources."encodeurl-1.0.2"
       sources."enquirer-2.3.6"
@@ -105935,7 +105582,7 @@ in
         ];
       })
       sources."browserify-zlib-0.2.0"
-      sources."browserslist-4.17.6"
+      sources."browserslist-4.18.0"
       sources."bser-2.1.1"
       sources."buffer-5.2.1"
       sources."buffer-from-1.1.2"
@@ -106074,7 +105721,7 @@ in
       sources."duplexer2-0.1.4"
       sources."duplexify-3.7.1"
       sources."ecc-jsbn-0.1.2"
-      sources."electron-to-chromium-1.3.895"
+      sources."electron-to-chromium-1.3.896"
       (sources."elliptic-6.5.4" // {
         dependencies = [
           sources."bn.js-4.12.0"
@@ -110803,7 +110450,7 @@ in
           sources."pako-1.0.11"
         ];
       })
-      sources."browserslist-4.17.6"
+      sources."browserslist-4.18.0"
       (sources."buffer-4.9.2" // {
         dependencies = [
           sources."isarray-1.0.0"
@@ -110957,7 +110604,7 @@ in
       sources."duplexer2-0.1.4"
       sources."ecc-jsbn-0.1.2"
       sources."ee-first-1.1.1"
-      sources."electron-to-chromium-1.3.895"
+      sources."electron-to-chromium-1.3.896"
       (sources."elliptic-6.5.4" // {
         dependencies = [
           sources."bn.js-4.12.0"
@@ -113020,7 +112667,7 @@ in
       sources."statuses-1.5.0"
       sources."string_decoder-0.10.31"
       sources."supports-color-7.2.0"
-      sources."systeminformation-5.9.11"
+      sources."systeminformation-5.9.12"
       sources."to-regex-range-5.0.1"
       sources."toidentifier-1.0.0"
       sources."tslib-2.3.1"
@@ -113920,10 +113567,10 @@ in
   pyright = nodeEnv.buildNodePackage {
     name = "pyright";
     packageName = "pyright";
-    version = "1.1.186";
+    version = "1.1.187";
     src = fetchurl {
-      url = "https://registry.npmjs.org/pyright/-/pyright-1.1.186.tgz";
-      sha512 = "W5Ke8Lqop4HpabSMOTWRd6bRQx1i+PTAHENoa5RQHMsGV50y8WwmNOGcxeFixdz64UfXPO2Ye2XoR5wEz3JU8w==";
+      url = "https://registry.npmjs.org/pyright/-/pyright-1.1.187.tgz";
+      sha512 = "g3M7FoNH1HiCmOK0c6Y7c4KdUSqwDyuUQKiU11onzHT17ZHLpcLo7drDBEnBREUSlG30FpxRKFHqk0doo90Yyg==";
     };
     buildInputs = globalBuildInputs;
     meta = {
@@ -114573,7 +114220,7 @@ in
         ];
       })
       sources."browserify-zlib-0.1.4"
-      sources."browserslist-4.17.6"
+      sources."browserslist-4.18.0"
       sources."buffer-5.7.1"
       sources."buffer-alloc-1.2.0"
       sources."buffer-alloc-unsafe-1.1.0"
@@ -114831,7 +114478,7 @@ in
       sources."duplexify-3.7.1"
       sources."ee-first-1.1.1"
       sources."ejs-2.7.4"
-      sources."electron-to-chromium-1.3.895"
+      sources."electron-to-chromium-1.3.896"
       (sources."elliptic-6.5.4" // {
         dependencies = [
           sources."bn.js-4.12.0"
@@ -116140,7 +115787,7 @@ in
       sources."iconv-lite-0.6.3"
       sources."is-fullwidth-code-point-3.0.0"
       sources."is-potential-custom-element-name-1.0.1"
-      sources."jsdom-18.0.1"
+      sources."jsdom-18.1.0"
       sources."levn-0.3.0"
       sources."mime-db-1.51.0"
       sources."mime-types-2.1.34"
@@ -117090,7 +116737,7 @@ in
       sources."supports-color-5.5.0"
       (sources."table-6.7.3" // {
         dependencies = [
-          sources."ajv-8.7.1"
+          sources."ajv-8.8.0"
           sources."json-schema-traverse-1.0.0"
         ];
       })
@@ -117623,7 +117270,7 @@ in
       sources."async-2.6.3"
       sources."asynckit-0.4.0"
       sources."at-least-node-1.0.0"
-      (sources."aws-sdk-2.1027.0" // {
+      (sources."aws-sdk-2.1028.0" // {
         dependencies = [
           sources."buffer-4.9.2"
           sources."ieee754-1.1.13"
@@ -119023,7 +118670,7 @@ in
       sources."cors-2.8.5"
       sources."debug-4.3.2"
       sources."engine.io-6.0.1"
-      sources."engine.io-parser-5.0.1"
+      sources."engine.io-parser-5.0.2"
       sources."mime-db-1.51.0"
       sources."mime-types-2.1.34"
       sources."ms-2.1.2"
@@ -120262,7 +119909,7 @@ in
       sources."async-1.5.2"
       sources."async-limiter-1.0.1"
       sources."asynckit-0.4.0"
-      (sources."aws-sdk-2.1027.0" // {
+      (sources."aws-sdk-2.1028.0" // {
         dependencies = [
           sources."uuid-3.3.2"
         ];
@@ -121054,7 +120701,7 @@ in
       sources."@types/minimist-1.2.2"
       sources."@types/normalize-package-data-2.4.1"
       sources."@types/parse-json-4.0.0"
-      sources."ajv-8.7.1"
+      sources."ajv-8.8.0"
       sources."ansi-regex-5.0.1"
       sources."ansi-styles-3.2.1"
       sources."array-union-2.1.0"
@@ -122350,7 +121997,7 @@ in
       sources."@textlint/utils-12.0.2"
       sources."@types/mdast-3.0.10"
       sources."@types/unist-2.0.6"
-      sources."ajv-8.7.1"
+      sources."ajv-8.8.0"
       sources."ansi-regex-2.1.1"
       sources."ansi-styles-2.2.1"
       sources."argparse-1.0.10"
@@ -125413,7 +125060,7 @@ in
       sources."supports-color-5.5.0"
       (sources."table-6.7.3" // {
         dependencies = [
-          sources."ajv-8.7.1"
+          sources."ajv-8.8.0"
           sources."json-schema-traverse-1.0.0"
         ];
       })
@@ -125701,7 +125348,7 @@ in
       sources."brace-expansion-1.1.11"
       sources."braces-3.0.2"
       sources."browser-stdout-1.3.1"
-      sources."browserslist-4.17.6"
+      sources."browserslist-4.18.0"
       sources."buffer-crc32-0.2.13"
       sources."buffer-from-1.1.2"
       sources."call-bind-1.0.2"
@@ -125746,7 +125393,7 @@ in
       sources."domelementtype-2.2.0"
       sources."domhandler-4.2.2"
       sources."domutils-2.8.0"
-      sources."electron-to-chromium-1.3.895"
+      sources."electron-to-chromium-1.3.896"
       sources."emoji-regex-8.0.0"
       sources."emojis-list-3.0.0"
       sources."enhanced-resolve-5.8.3"
@@ -127976,7 +127623,7 @@ in
       sources."supports-color-7.2.0"
       (sources."table-6.7.3" // {
         dependencies = [
-          sources."ajv-8.7.1"
+          sources."ajv-8.8.0"
           sources."ansi-regex-5.0.1"
           sources."json-schema-traverse-1.0.0"
           sources."strip-ansi-6.0.1"
@@ -128083,12 +127730,12 @@ in
       sources."acorn-import-assertions-1.8.0"
       sources."ajv-6.12.6"
       sources."ajv-keywords-3.5.2"
-      sources."browserslist-4.17.6"
+      sources."browserslist-4.18.0"
       sources."buffer-from-1.1.2"
       sources."caniuse-lite-1.0.30001280"
       sources."chrome-trace-event-1.0.3"
       sources."commander-2.20.3"
-      sources."electron-to-chromium-1.3.895"
+      sources."electron-to-chromium-1.3.896"
       sources."enhanced-resolve-5.8.3"
       sources."es-module-lexer-0.9.3"
       sources."escalade-3.1.1"
@@ -128215,10 +127862,10 @@ in
   webpack-dev-server = nodeEnv.buildNodePackage {
     name = "webpack-dev-server";
     packageName = "webpack-dev-server";
-    version = "4.4.0";
+    version = "4.5.0";
     src = fetchurl {
-      url = "https://registry.npmjs.org/webpack-dev-server/-/webpack-dev-server-4.4.0.tgz";
-      sha512 = "+S0XRIbsopVjPFjCO8I07FXYBWYqkFmuP56ucGMTs2hA/gV4q2M9xTmNo5Tg4o8ffRR+Nm3AsXnQXxKRyYovrA==";
+      url = "https://registry.npmjs.org/webpack-dev-server/-/webpack-dev-server-4.5.0.tgz";
+      sha512 = "Ss4WptsUjYa+3hPI4iYZYEc8FrtnfkaPrm5WTjk9ux5kiCS718836srs0ppKMHRaCHP5mQ6g4JZGcfDdGbCjpQ==";
     };
     dependencies = [
       sources."@nodelib/fs.scandir-2.1.5"
