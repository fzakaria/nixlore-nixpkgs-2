From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodePackages: update to latest
Date: Mon, 12 Jun 2023 19:55:06 +0000
Message-ID: <237419.patch.ba4e037ab793@nixpkgs.nixlore.dev>
In-Reply-To: <237419@nixpkgs.nixlore.dev>
References: <237419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237419/commits/ba4e037ab793613c607e96871e14c90bef101def
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../node-packages/node-packages.json          |    1 -
 .../node-packages/node-packages.nix           | 1306 +++++++----------
 2 files changed, 522 insertions(+), 785 deletions(-)

diff --git a/pkgs/development/node-packages/node-packages.json b/pkgs/development/node-packages/node-packages.json
index c8aede0935b9..635677feb6a1 100644
--- a/pkgs/development/node-packages/node-packages.json
+++ b/pkgs/development/node-packages/node-packages.json
@@ -214,7 +214,6 @@
 , "lua-fmt"
 , "lv_font_conv"
 , "madoko"
-, "mailwind"
 , "markdownlint-cli"
 , "markdownlint-cli2"
 , "markdown-link-check"
diff --git a/pkgs/development/node-packages/node-packages.nix b/pkgs/development/node-packages/node-packages.nix
index 982d16e370e6..a4110da48ed1 100644
--- a/pkgs/development/node-packages/node-packages.nix
+++ b/pkgs/development/node-packages/node-packages.nix
@@ -6007,31 +6007,31 @@ let
         sha512 = "k2Ty1JcVojjJFwrg/ThKi2ujJ7XNLYaFGNB/bWT9wGR+oSMJHMa5w+CUq6p/pVrKeNNgA7pCqEcjSnHVoqJQFw==";
       };
     };
-    "@gitbeaker/core-39.0.0" = {
+    "@gitbeaker/core-39.1.0" = {
       name = "_at_gitbeaker_slash_core";
       packageName = "@gitbeaker/core";
-      version = "39.0.0";
+      version = "39.1.0";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@gitbeaker/core/-/core-39.0.0.tgz";
-        sha512 = "QJ28jhfuvUnjQ2d44XC9+fVlho/KjAcFDr2/JuAYex5F6S6bOeYJnz2emuGDCGK8sc5u7BiqRz34KcCsxFM4pA==";
+        url = "https://registry.npmjs.org/@gitbeaker/core/-/core-39.1.0.tgz";
+        sha512 = "uw6QqrGavIZkOuSNFF9KsosasLzE8VbT5da5vu4eIoBws3yu8aOSUI0ieikNxQXqx/O/IN4tp065YUDh/Wm2yw==";
       };
     };
-    "@gitbeaker/requester-utils-39.0.0" = {
+    "@gitbeaker/requester-utils-39.1.0" = {
       name = "_at_gitbeaker_slash_requester-utils";
       packageName = "@gitbeaker/requester-utils";
-      version = "39.0.0";
+      version = "39.1.0";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@gitbeaker/requester-utils/-/requester-utils-39.0.0.tgz";
-        sha512 = "zgKMSS2hgS1yj4/wdgKslsoKbY3/nBgcwCoxiFmBjPW6asNOJICyXXhftwixbJfDWYpNz0CV7brApGN98idshA==";
+        url = "https://registry.npmjs.org/@gitbeaker/requester-utils/-/requester-utils-39.1.0.tgz";
+        sha512 = "dI02ABoGQluMNQ+o6K7ar1/yUnMQ4kX2Dk6yYIFWTqZEg4ZQRrkiBL7pcthTXOvq8lvlYC5j2NKpdddhbK3Q9g==";
       };
     };
-    "@gitbeaker/rest-39.0.0" = {
+    "@gitbeaker/rest-39.1.0" = {
       name = "_at_gitbeaker_slash_rest";
       packageName = "@gitbeaker/rest";
-      version = "39.0.0";
+      version = "39.1.0";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@gitbeaker/rest/-/rest-39.0.0.tgz";
-        sha512 = "epl3ZPIVCYWE8pYj7f6E3cwxFz1tt1fViJzpYWco4Xj3HPh/bp3YbNjKFnMe7nY6QdKsDHOobWAtxORLJarOlA==";
+        url = "https://registry.npmjs.org/@gitbeaker/rest/-/rest-39.1.0.tgz";
+        sha512 = "1sXGl+efawaDaSKZOVxU3+GT/ETdWSkze6MFj8P5ATdddc+GgR+ZvHEJFqBJs8gKQ/jsFGdtFIFnB1HYmJKBzw==";
       };
     };
     "@glideapps/ts-necessities-2.1.3" = {
@@ -9058,13 +9058,13 @@ let
         sha512 = "0J3oowPURZJ4Dn1p1WpQ46E4+CoV20KTn1cvsNiDl6Hmbw+qoljKQnArJJzNFeZQxWo4R7/S42PrzKJTVYh68Q==";
       };
     };
-    "@oclif/plugin-not-found-2.3.24" = {
+    "@oclif/plugin-not-found-2.3.25" = {
       name = "_at_oclif_slash_plugin-not-found";
       packageName = "@oclif/plugin-not-found";
-      version = "2.3.24";
+      version = "2.3.25";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@oclif/plugin-not-found/-/plugin-not-found-2.3.24.tgz";
-        sha512 = "N3fOr7OlpwGSNjo4Tf0LFLClHfj/zrcQSn23Paw0apovmwI46QMiOvk2JWOpf1xvGZL5e7izejWd7tK1fUxGEQ==";
+        url = "https://registry.npmjs.org/@oclif/plugin-not-found/-/plugin-not-found-2.3.25.tgz";
+        sha512 = "M9wSPP+mS4ZDbnVOYq/Im/Opz8wFhloJlcGBOQAN8Fwryh+UY/SbkkfN+U96czzkUQQOqPKVwOdGK277KPT6HA==";
       };
     };
     "@oclif/plugin-plugins-2.4.7" = {
@@ -9076,13 +9076,13 @@ let
         sha512 = "6fzUDLWrSK7n6+EBrEekEEYrYTCneRoOF9TzojkjuFn1+ailvUlr98G90bblxKOyy8fqMe7QjvqwTgIDQ9ZIzg==";
       };
     };
-    "@oclif/plugin-update-3.1.17" = {
+    "@oclif/plugin-update-3.1.18" = {
       name = "_at_oclif_slash_plugin-update";
       packageName = "@oclif/plugin-update";
-      version = "3.1.17";
+      version = "3.1.18";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@oclif/plugin-update/-/plugin-update-3.1.17.tgz";
-        sha512 = "G2PdhvKmt3yXRcAb7o8D7PCT3/bImpImphAdaDgrQfCwtYHYd7bsfThCF5hKa+UiSrGTpGLWoDHTkAydXpFJNw==";
+        url = "https://registry.npmjs.org/@oclif/plugin-update/-/plugin-update-3.1.18.tgz";
+        sha512 = "wY7wD5PkkLW0EpBR3vFcpBBr9wPhVYQwB8KjOnQSzUbQGjPIvHBnb7ud9bRjk0t9fbGo5IFvNFTIFh8u3KESKg==";
       };
     };
     "@oclif/plugin-warn-if-update-available-2.0.37" = {
@@ -9247,13 +9247,13 @@ let
         sha512 = "8QFz29Fg5jDuTPXVtey05BLm7OB+M8fnvE64RNegzX7U+5NUXcOcnpTIK0YfSHBg8gYd0oxIq3IZTe9SfPZiRw==";
       };
     };
-    "@octokit/plugin-rest-endpoint-methods-7.2.0" = {
+    "@octokit/plugin-rest-endpoint-methods-7.2.1" = {
       name = "_at_octokit_slash_plugin-rest-endpoint-methods";
       packageName = "@octokit/plugin-rest-endpoint-methods";
-      version = "7.2.0";
+      version = "7.2.1";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@octokit/plugin-rest-endpoint-methods/-/plugin-rest-endpoint-methods-7.2.0.tgz";
-        sha512 = "yZhsKs8QnQbEpeAUd0WGgNJLoVHzENir7H0JmZg9BWRCZB+Fmqj7x/+sUFK7kw24XjWWVIQ4qGswps42/lmiIQ==";
+        url = "https://registry.npmjs.org/@octokit/plugin-rest-endpoint-methods/-/plugin-rest-endpoint-methods-7.2.1.tgz";
+        sha512 = "UmlNrrcF+AXxcxhZslTt1a/8aDxUKH0trrt/mJCxEPrWbW1ZEc+6xxcd5/n0iw3b+Xo8UBJQUKDr71+vNCBpRQ==";
       };
     };
     "@octokit/plugin-retry-3.0.9" = {
@@ -9346,13 +9346,13 @@ let
         sha512 = "eJ2jbzjdijiL3B4PrSQaSjuF2sPEQPVCPzBvTHJD9Nz+9dw2SGH4K4xeQJ77YfTq5bRQ+bD8wT11JbeDPmxmGg==";
       };
     };
-    "@octokit/types-9.3.0" = {
+    "@octokit/types-9.3.1" = {
       name = "_at_octokit_slash_types";
       packageName = "@octokit/types";
-      version = "9.3.0";
+      version = "9.3.1";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@octokit/types/-/types-9.3.0.tgz";
-        sha512 = "ZNO1In0QuWZLDngSLcn5H4ExRhYOd1rDcWnwc/LuR55cO1d6Sex6+T6RiSQwp/tyEg7eNWx+MUdJGL7Fu1kMjw==";
+        url = "https://registry.npmjs.org/@octokit/types/-/types-9.3.1.tgz";
+        sha512 = "zfJzyXLHC42sWcn2kS+oZ/DRvFZBYCCbfInZtwp1Uopl1qh6pRg4NSP/wFX1xCOpXvEkctiG1sxlSlkZmzvxdw==";
       };
     };
     "@opencensus/core-0.0.8" = {
@@ -11191,22 +11191,22 @@ let
         sha512 = "HIPGwxUOtmJWTsXamJ9P3IYmvpI548c6moY+n4672a6HHo6xK2sShrQVtlJUkosMqvki30LDceydsTtHruVX3w==";
       };
     };
-    "@shopify/cli-kit-3.46.3" = {
+    "@shopify/cli-kit-3.46.4" = {
       name = "_at_shopify_slash_cli-kit";
       packageName = "@shopify/cli-kit";
-      version = "3.46.3";
+      version = "3.46.4";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@shopify/cli-kit/-/cli-kit-3.46.3.tgz";
-        sha512 = "8soaS7bvSVMc8m8lYo4TSiTHuO6a6w8AAeVwudCM3bgdm7UCr19WOA2uZdbKLvbeIUYC3SlJEybWTMkYsj4QaQ==";
+        url = "https://registry.npmjs.org/@shopify/cli-kit/-/cli-kit-3.46.4.tgz";
+        sha512 = "DhLgvEqVAUUHFDS/kalovAx301l9xGbrt9BPpGgQWX7bMOTAaY+krbu4wYtH//CP2sQx8hTsVGaE9onCCRin4A==";
       };
     };
-    "@shopify/plugin-did-you-mean-3.46.3" = {
+    "@shopify/plugin-did-you-mean-3.46.4" = {
       name = "_at_shopify_slash_plugin-did-you-mean";
       packageName = "@shopify/plugin-did-you-mean";
-      version = "3.46.3";
+      version = "3.46.4";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@shopify/plugin-did-you-mean/-/plugin-did-you-mean-3.46.3.tgz";
-        sha512 = "gAD9YZ8OYUB6OXHIfi/gTBXEcM2mIno3FqUuK3g+Rm88UcktrAUCbW2fvWyE0GpFcpY2TPVnilpjqF0hhae+Jg==";
+        url = "https://registry.npmjs.org/@shopify/plugin-did-you-mean/-/plugin-did-you-mean-3.46.4.tgz";
+        sha512 = "akVE/ZrucHk71RLZlRpt3F+dnxCCqViifmlyiqkCsWgKkzjHgctIZ5Apni52TcVWXjuZWhH7TvW3dormzL1sJQ==";
       };
     };
     "@sideway/address-4.1.4" = {
@@ -11857,13 +11857,13 @@ let
         sha512 = "sJ902EfIzn1Fa+qYmjdQqh8tPsoxyBz+8yBKC2HKUxyezKJFwPGOn7pv4WY6QuQW//ySQi5lJjA/ZT9sNWWNTg==";
       };
     };
-    "@swc/wasm-1.3.62" = {
+    "@swc/wasm-1.3.63" = {
       name = "_at_swc_slash_wasm";
       packageName = "@swc/wasm";
-      version = "1.3.62";
+      version = "1.3.63";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@swc/wasm/-/wasm-1.3.62.tgz";
-        sha512 = "bpNIecCawYbMoeefz+5NvS5LWKNR9t56qQ0Udut5EzRA2c9AATxMf4yK33sYqEg3MqiuwkV/AmClOtVrnr2MxQ==";
+        url = "https://registry.npmjs.org/@swc/wasm/-/wasm-1.3.63.tgz";
+        sha512 = "J4TBoP1NBH7ud/5d5NuwCQBdJ/jAn6Wt7YfF5/eHCGgAJ8acKf1AhVQ2hS6zaTsNiqw2kSbT00QDMY8acp7wfw==";
       };
     };
     "@szmarczak/http-timer-1.1.2" = {
@@ -12973,13 +12973,13 @@ let
         sha512 = "qelS/Ra6sacc4loe/3MSjXNL1dNQ/GjxNHVzuChwMfmk7HuycRLVQN2qNY3XahK+fZc5E2szqQSKUyAF0E+2bg==";
       };
     };
-    "@types/node-14.18.49" = {
+    "@types/node-14.18.50" = {
       name = "_at_types_slash_node";
       packageName = "@types/node";
-      version = "14.18.49";
+      version = "14.18.50";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@types/node/-/node-14.18.49.tgz";
-        sha512 = "bJhkIh+GsIpLIJ/QlMYI30O1ZGDeUq+8S9uCq2fR3EYPvpnXtU0KsDJcljONyvyowjmYCQ3BxJje2CMXzCCvSg==";
+        url = "https://registry.npmjs.org/@types/node/-/node-14.18.50.tgz";
+        sha512 = "DdJP83r2Zp5x32la3jEzjIlB85+2gMPUHP1xFL2xFORzbJ94sNwh4b6ZBaF6EN/7BTII6mba3yakqfLEnt5eZg==";
       };
     };
     "@types/node-15.14.9" = {
@@ -13063,15 +13063,6 @@ let
         sha512 = "OPs5WnnT1xkCBiuQrZA4+YAV4HEJejmHneyraIaxsbev5yCEr6KMwINNFP9wQeFIw8FWcoTqF3vQsa5CDaI+8Q==";
       };
     };
-    "@types/node-20.2.3" = {
-      name = "_at_types_slash_node";
-      packageName = "@types/node";
-      version = "20.2.3";
-      src = fetchurl {
-        url = "https://registry.npmjs.org/@types/node/-/node-20.2.3.tgz";
-        sha512 = "pg9d0yC4rVNWQzX8U7xb4olIOFuuVL9za3bzMT2pu2SU0SNEi66i2qrvhE2qt0HvkhuCaWJu7pLNOt/Pj8BIrw==";
-      };
-    };
     "@types/node-20.2.5" = {
       name = "_at_types_slash_node";
       packageName = "@types/node";
@@ -13081,13 +13072,13 @@ let
         sha512 = "JJulVEQXmiY9Px5axXHeYGLSjhkZEnD+MDPDGbCbIAbMslkKwmygtZFy1X6s/075Yo94sf8GuSlFfPzysQrWZQ==";
       };
     };
-    "@types/node-20.2.6" = {
+    "@types/node-20.3.0" = {
       name = "_at_types_slash_node";
       packageName = "@types/node";
-      version = "20.2.6";
+      version = "20.3.0";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@types/node/-/node-20.2.6.tgz";
-        sha512 = "GQBWUtGoefMEOx/vu+emHEHU5aw6JdDoEtZhoBrHFPZbA/YNRFfN996XbBASEWdvmLSLyv9FKYppYGyZjCaq/g==";
+        url = "https://registry.npmjs.org/@types/node/-/node-20.3.0.tgz";
+        sha512 = "cumHmIAf6On83X7yP+LrsEyUOf/YlociZelmpRYaGFydoaPdxdt80MAbu6vWerQT2COCp2nPvHdsbD7tHn/YlQ==";
       };
     };
     "@types/node-6.14.13" = {
@@ -13225,13 +13216,22 @@ let
         sha512 = "bAb4j3LH2FLMCmZWow7XIKTt51+duiDjjfzR6gjhqT3ZJn9A20G9BuXELkhmM6dI6ahNpDqyL4eUAJVmR0b4JA==";
       };
     };
-    "@types/react-18.2.10" = {
+    "@types/react-18.2.11" = {
+      name = "_at_types_slash_react";
+      packageName = "@types/react";
+      version = "18.2.11";
+      src = fetchurl {
+        url = "https://registry.npmjs.org/@types/react/-/react-18.2.11.tgz";
+        sha512 = "+hsJr9hmwyDecSMQAmX7drgbDpyE+EgSF6t7+5QEBAn1tQK7kl1vWZ4iRf6SjQ8lk7dyEULxUmZOIpN0W5baZA==";
+      };
+    };
+    "@types/react-18.2.12" = {
       name = "_at_types_slash_react";
       packageName = "@types/react";
-      version = "18.2.10";
+      version = "18.2.12";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@types/react/-/react-18.2.10.tgz";
-        sha512 = "5UTpmDa5L+PgTLXhLPNolv7/Qh+1YQuy4fsh/IahJbvtaLz2g9qX0CKsE0rBQCvn9ymt9NpvZENZwclbLKc3EQ==";
+        url = "https://registry.npmjs.org/@types/react/-/react-18.2.12.tgz";
+        sha512 = "ndmBMLCgn38v3SntMeoJaIrO6tGHYKMEBohCUmw8HoLLQdRMOIGXfeYaBTLe2lsFaSB3MOK1VXscYFnmLtTSmw==";
       };
     };
     "@types/readdir-glob-1.1.1" = {
@@ -13585,76 +13585,76 @@ let
         sha512 = "S9q47ByT2pPvD65IvrWp7qppVMpk9WGMbVq9wbWZOHg6tnXSD4vyhao6nOSBwwfDdV2p3Kx9evA9vI+XWTfDvw==";
       };
     };
-    "@typescript-eslint/eslint-plugin-5.59.9" = {
+    "@typescript-eslint/eslint-plugin-5.59.11" = {
       name = "_at_typescript-eslint_slash_eslint-plugin";
       packageName = "@typescript-eslint/eslint-plugin";
-      version = "5.59.9";
+      version = "5.59.11";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@typescript-eslint/eslint-plugin/-/eslint-plugin-5.59.9.tgz";
-        sha512 = "4uQIBq1ffXd2YvF7MAvehWKW3zVv/w+mSfRAu+8cKbfj3nwzyqJLNcZJpQ/WZ1HLbJDiowwmQ6NO+63nCA+fqA==";
+        url = "https://registry.npmjs.org/@typescript-eslint/eslint-plugin/-/eslint-plugin-5.59.11.tgz";
+        sha512 = "XxuOfTkCUiOSyBWIvHlUraLw/JT/6Io1365RO6ZuI88STKMavJZPNMU0lFcUTeQXEhHiv64CbxYxBNoDVSmghg==";
       };
     };
-    "@typescript-eslint/parser-5.59.9" = {
+    "@typescript-eslint/parser-5.59.11" = {
       name = "_at_typescript-eslint_slash_parser";
       packageName = "@typescript-eslint/parser";
-      version = "5.59.9";
+      version = "5.59.11";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@typescript-eslint/parser/-/parser-5.59.9.tgz";
-        sha512 = "FsPkRvBtcLQ/eVK1ivDiNYBjn3TGJdXy2fhXX+rc7czWl4ARwnpArwbihSOHI2Peg9WbtGHrbThfBUkZZGTtvQ==";
+        url = "https://registry.npmjs.org/@typescript-eslint/parser/-/parser-5.59.11.tgz";
+        sha512 = "s9ZF3M+Nym6CAZEkJJeO2TFHHDsKAM3ecNkLuH4i4s8/RCPnF5JRip2GyviYkeEAcwGMJxkqG9h2dAsnA1nZpA==";
       };
     };
-    "@typescript-eslint/scope-manager-5.59.9" = {
+    "@typescript-eslint/scope-manager-5.59.11" = {
       name = "_at_typescript-eslint_slash_scope-manager";
       packageName = "@typescript-eslint/scope-manager";
-      version = "5.59.9";
+      version = "5.59.11";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@typescript-eslint/scope-manager/-/scope-manager-5.59.9.tgz";
-        sha512 = "8RA+E+w78z1+2dzvK/tGZ2cpGigBZ58VMEHDZtpE1v+LLjzrYGc8mMaTONSxKyEkz3IuXFM0IqYiGHlCsmlZxQ==";
+        url = "https://registry.npmjs.org/@typescript-eslint/scope-manager/-/scope-manager-5.59.11.tgz";
+        sha512 = "dHFOsxoLFtrIcSj5h0QoBT/89hxQONwmn3FOQ0GOQcLOOXm+MIrS8zEAhs4tWl5MraxCY3ZJpaXQQdFMc2Tu+Q==";
       };
     };
-    "@typescript-eslint/type-utils-5.59.9" = {
+    "@typescript-eslint/type-utils-5.59.11" = {
       name = "_at_typescript-eslint_slash_type-utils";
       packageName = "@typescript-eslint/type-utils";
-      version = "5.59.9";
+      version = "5.59.11";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@typescript-eslint/type-utils/-/type-utils-5.59.9.tgz";
-        sha512 = "ksEsT0/mEHg9e3qZu98AlSrONAQtrSTljL3ow9CGej8eRo7pe+yaC/mvTjptp23Xo/xIf2mLZKC6KPv4Sji26Q==";
+        url = "https://registry.npmjs.org/@typescript-eslint/type-utils/-/type-utils-5.59.11.tgz";
+        sha512 = "LZqVY8hMiVRF2a7/swmkStMYSoXMFlzL6sXV6U/2gL5cwnLWQgLEG8tjWPpaE4rMIdZ6VKWwcffPlo1jPfk43g==";
       };
     };
-    "@typescript-eslint/types-5.59.9" = {
+    "@typescript-eslint/types-5.59.11" = {
       name = "_at_typescript-eslint_slash_types";
       packageName = "@typescript-eslint/types";
-      version = "5.59.9";
+      version = "5.59.11";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@typescript-eslint/types/-/types-5.59.9.tgz";
-        sha512 = "uW8H5NRgTVneSVTfiCVffBb8AbwWSKg7qcA4Ot3JI3MPCJGsB4Db4BhvAODIIYE5mNj7Q+VJkK7JxmRhk2Lyjw==";
+        url = "https://registry.npmjs.org/@typescript-eslint/types/-/types-5.59.11.tgz";
+        sha512 = "epoN6R6tkvBYSc+cllrz+c2sOFWkbisJZWkOE+y3xHtvYaOE6Wk6B8e114McRJwFRjGvYdJwLXQH5c9osME/AA==";
       };
     };
-    "@typescript-eslint/typescript-estree-5.59.9" = {
+    "@typescript-eslint/typescript-estree-5.59.11" = {
       name = "_at_typescript-eslint_slash_typescript-estree";
       packageName = "@typescript-eslint/typescript-estree";
-      version = "5.59.9";
+      version = "5.59.11";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@typescript-eslint/typescript-estree/-/typescript-estree-5.59.9.tgz";
-        sha512 = "pmM0/VQ7kUhd1QyIxgS+aRvMgw+ZljB3eDb+jYyp6d2bC0mQWLzUDF+DLwCTkQ3tlNyVsvZRXjFyV0LkU/aXjA==";
+        url = "https://registry.npmjs.org/@typescript-eslint/typescript-estree/-/typescript-estree-5.59.11.tgz";
+        sha512 = "YupOpot5hJO0maupJXixi6l5ETdrITxeo5eBOeuV7RSKgYdU3G5cxO49/9WRnJq9EMrB7AuTSLH/bqOsXi7wPA==";
       };
     };
-    "@typescript-eslint/utils-5.59.9" = {
+    "@typescript-eslint/utils-5.59.11" = {
       name = "_at_typescript-eslint_slash_utils";
       packageName = "@typescript-eslint/utils";
-      version = "5.59.9";
+      version = "5.59.11";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@typescript-eslint/utils/-/utils-5.59.9.tgz";
-        sha512 = "1PuMYsju/38I5Ggblaeb98TOoUvjhRvLpLa1DoTOFaLWqaXl/1iQ1eGurTXgBY58NUdtfTXKP5xBq7q9NDaLKg==";
+        url = "https://registry.npmjs.org/@typescript-eslint/utils/-/utils-5.59.11.tgz";
+        sha512 = "didu2rHSOMUdJThLk4aZ1Or8IcO3HzCw/ZvEjTTIfjIrcdd5cvSIwwDy2AOlE7htSNp7QIZ10fLMyRCveesMLg==";
       };
     };
-    "@typescript-eslint/visitor-keys-5.59.9" = {
+    "@typescript-eslint/visitor-keys-5.59.11" = {
       name = "_at_typescript-eslint_slash_visitor-keys";
       packageName = "@typescript-eslint/visitor-keys";
-      version = "5.59.9";
+      version = "5.59.11";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@typescript-eslint/visitor-keys/-/visitor-keys-5.59.9.tgz";
-        sha512 = "bT7s0td97KMaLwpEBckbzj/YohnvXtqbe2XgqNvTl6RJVakY5mvENOTPvw5u66nljfZxthESpDozs86U+oLY8Q==";
+        url = "https://registry.npmjs.org/@typescript-eslint/visitor-keys/-/visitor-keys-5.59.11.tgz";
+        sha512 = "KGYniTGG3AMTuKF9QBD7EIrvufkB6O6uX3knP73xbKLMpH+QRPcgnCxjWXSHjMRuOxFLovljqQgQpR0c7GvjoA==";
       };
     };
     "@uphold/request-logger-2.0.0" = {
@@ -14116,13 +14116,13 @@ let
         sha512 = "/yrv59IEnmh655z1oeDnGcvMYwnEzNzHLgeYcQCkhYX0xBvYWrAuefoiLcPBUkMpJsb46bqQ6Yv4pwTTQ4d3Qg==";
       };
     };
-    "@vscode/test-electron-2.3.2" = {
+    "@vscode/test-electron-2.3.3" = {
       name = "_at_vscode_slash_test-electron";
       packageName = "@vscode/test-electron";
-      version = "2.3.2";
+      version = "2.3.3";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@vscode/test-electron/-/test-electron-2.3.2.tgz";
-        sha512 = "CRfQIs5Wi5Ok5SUCC3PTvRRXa74LD43cSXHC8EuNlmHHEPaJa/AGrv76brcA1hVSxrdja9tiYwp95Lq8kwY0tw==";
+        url = "https://registry.npmjs.org/@vscode/test-electron/-/test-electron-2.3.3.tgz";
+        sha512 = "hgXCkDP0ibboF1K6seqQYyHAzCURgTwHS/6QU7slhwznDLwsRwg9bhfw1CZdyUEw8vvCmlrKWnd7BlQnI0BC4w==";
       };
     };
     "@vue/cli-shared-utils-5.0.8" = {
@@ -15520,22 +15520,22 @@ let
         sha512 = "nzvgl3VfhcELQ8LyVrYOru+UtAy1nrygk2+AGbTm8a5YcO6o8lSjAT+pfg3vJWxIoZKOUhrK6UU7xW/+00kQrg==";
       };
     };
-    "@zwave-js/cc-10.23.2" = {
+    "@zwave-js/cc-10.23.3" = {
       name = "_at_zwave-js_slash_cc";
       packageName = "@zwave-js/cc";
-      version = "10.23.2";
+      version = "10.23.3";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@zwave-js/cc/-/cc-10.23.2.tgz";
-        sha512 = "oVRz5B1r0dWnRtmWHdfAvZ6qZTBoKoxaTbutI3yTn4Dn4QIb/cbYsO13JcRqHU5AHvWAbeGJR8mCSgFOLEOkjg==";
+        url = "https://registry.npmjs.org/@zwave-js/cc/-/cc-10.23.3.tgz";
+        sha512 = "R9sI0V6bbhXlq0QgO88lFZ2+AHG443tkCAKcP/NojOapUGmpjINqm54vKQWjFB3Y+9ZzoYvlBCFowzg/pG7uEw==";
       };
     };
-    "@zwave-js/config-10.23.2" = {
+    "@zwave-js/config-10.23.3" = {
       name = "_at_zwave-js_slash_config";
       packageName = "@zwave-js/config";
-      version = "10.23.2";
+      version = "10.23.3";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@zwave-js/config/-/config-10.23.2.tgz";
-        sha512 = "8ip9AJohZlxZvL9Yv6RASzV1IbQOs/KJiyKWEjw23IOhHK1ZrFZq/vjUeNNKKivqHKoJ9kcjWACMT3Bfbb7DeQ==";
+        url = "https://registry.npmjs.org/@zwave-js/config/-/config-10.23.3.tgz";
+        sha512 = "L9ZyI3IW6PzD5oR2dFuACT7i4DY/p9ULiX4bO0CKADAKF+P8j4d0YRZNu2E1RN9uVB9lQUXLbHPgaxaJ3vD6Dg==";
       };
     };
     "@zwave-js/core-10.23.2" = {
@@ -15547,13 +15547,13 @@ let
         sha512 = "MkPTxpgEqsB8Z9lDqlL/9X8fYbuyKTFywuNkLr2qcmARq+gmSv14lKN+nZ0NbBVOe5MGX4QGiixE9HzX+JwGLw==";
       };
     };
-    "@zwave-js/host-10.23.2" = {
+    "@zwave-js/host-10.23.3" = {
       name = "_at_zwave-js_slash_host";
       packageName = "@zwave-js/host";
-      version = "10.23.2";
+      version = "10.23.3";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@zwave-js/host/-/host-10.23.2.tgz";
-        sha512 = "jk/XMk8tcG0xkT8Ndb68lYb9gjYKL5yq+q+/tZmGXlYa8ee6vX7COM0KbD07MWYnk8D0JE5AIfLtZWSksRxJng==";
+        url = "https://registry.npmjs.org/@zwave-js/host/-/host-10.23.3.tgz";
+        sha512 = "fI208VDRGVo7E2sbpritvbbEznklhYjHRxbkub/OdDuwXEH/ICYHd9t18lwdZnqVEbCxoKm9YH9gYOt2/C7vbA==";
       };
     };
     "@zwave-js/nvmedit-10.23.2" = {
@@ -15565,13 +15565,13 @@ let
         sha512 = "4T4ugKgk9ax2Ff5vR23LYW/wuTvakl+HeIml/sAHMt6BZF6llT/rqh9SWuj+T/2bFUGrdQDFCymzyAP+xPH1GA==";
       };
     };
-    "@zwave-js/serial-10.23.2" = {
+    "@zwave-js/serial-10.23.3" = {
       name = "_at_zwave-js_slash_serial";
       packageName = "@zwave-js/serial";
-      version = "10.23.2";
+      version = "10.23.3";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@zwave-js/serial/-/serial-10.23.2.tgz";
-        sha512 = "n+4+AHIDWgOzGmQfynF7YV7DQVYz/Gn1K87ED6UO/csR6F7L4FapWPOhUHa0uThHgajprFLWUtSAgj/dJQDvdQ==";
+        url = "https://registry.npmjs.org/@zwave-js/serial/-/serial-10.23.3.tgz";
+        sha512 = "7mMDyCXTdUm9nPHX6bE0QyEwllyhVwA8cGYJhusMdDTQR2dW1CartQfwPzRZVWuRN1LeHSVKDiPp6rhxoWx+ww==";
       };
     };
     "@zwave-js/shared-10.22.3" = {
@@ -15583,13 +15583,13 @@ let
         sha512 = "jOH7UJjeDh/QpjRBdHWH7PSL9A7G04T4siVYUwmlY0EehNuQjD3mdpZQeGvHAMUbGTDQ7SHNI1pA1ji6azuyDw==";
       };
     };
-    "@zwave-js/testing-10.23.2" = {
+    "@zwave-js/testing-10.23.3" = {
       name = "_at_zwave-js_slash_testing";
       packageName = "@zwave-js/testing";
-      version = "10.23.2";
+      version = "10.23.3";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@zwave-js/testing/-/testing-10.23.2.tgz";
-        sha512 = "36M0+L6mcHS+NA14FwZl4o3MDZ6OZmGsNTCKhcbnVn+glPId0cnPv7Z0YgkiUKB4hhwFpOHo/6yFg7DfzY4KQQ==";
+        url = "https://registry.npmjs.org/@zwave-js/testing/-/testing-10.23.3.tgz";
+        sha512 = "gRLdydDXmNrVdO7e+0LMbYcCUzbZu/q4rfqN5YAPypBzJXsd9oBx/2Ub2Lh4cqHhCr2n8jVL8XqVoCvmusIj6w==";
       };
     };
     "@zxing/text-encoding-0.9.0" = {
@@ -18562,6 +18562,15 @@ let
         sha512 = "e/Ovw2dyBCsUfAxhdKanSMAmLL9/SIpKCC++xWEMe/3OfETz/B5FisjQQNnnVfe5eGJjiLbFKts1V8ZPCelUHw==";
       };
     };
+    "aws-sdk-2.1396.0" = {
+      name = "aws-sdk";
+      packageName = "aws-sdk";
+      version = "2.1396.0";
+      src = fetchurl {
+        url = "https://registry.npmjs.org/aws-sdk/-/aws-sdk-2.1396.0.tgz";
+        sha512 = "5tAzB4pO9mfwb4XbDIv7wj4IsxaLI+KEAUZ8CR80sh2OdsP9AVGtMGH61dH6DQbHxCiwtLyQuoy7gZEuXv2ldQ==";
+      };
+    };
     "aws-sign2-0.6.0" = {
       name = "aws-sign2";
       packageName = "aws-sign2";
@@ -19183,13 +19192,13 @@ let
         sha512 = "ZNB4525U7BxT6v9C8LEtywyCgB4Pjnm7/bh+ru/Z9Ecxvg3fDjaJ6z305z9a61orQdbB1zqYHh5JbUqx4s4K0g==";
       };
     };
-    "bash-language-server-4.9.2" = {
+    "bash-language-server-4.10.0" = {
       name = "bash-language-server";
       packageName = "bash-language-server";
-      version = "4.9.2";
+      version = "4.10.0";
       src = fetchurl {
-        url = "https://registry.npmjs.org/bash-language-server/-/bash-language-server-4.9.2.tgz";
-        sha512 = "WchUA3WdUbgocLSJddbmECbkfHxp7hNFbFh7rLaPbqVsL9506HZYumlOQq1fcPGss1iTshJtQYyPzNsPV3XZag==";
+        url = "https://registry.npmjs.org/bash-language-server/-/bash-language-server-4.10.0.tgz";
+        sha512 = "MGrf+vbu1HQa2t8BRQQ1RjtryWOOxzumpyuv0QGNpMGHGmHj4lv2iIitNaseo2cuUyQ/cVLZkj6LMnAZl5kByQ==";
       };
     };
     "basic-auth-1.1.0" = {
@@ -19777,22 +19786,22 @@ let
         sha512 = "eupi1FBTJmPuAZdChnzTXLv2HBqFW2AICpzXZQLniP0V9FWWeeUQSMKES6sP8isy/xO0ijDexbgkdEyFVrsuJw==";
       };
     };
-    "bitcoinjs-lib-6.1.1" = {
+    "bitcoinjs-lib-6.1.2" = {
       name = "bitcoinjs-lib";
       packageName = "bitcoinjs-lib";
-      version = "6.1.1";
+      version = "6.1.2";
       src = fetchurl {
-        url = "https://registry.npmjs.org/bitcoinjs-lib/-/bitcoinjs-lib-6.1.1.tgz";
-        sha512 = "FYihfgTk29lt1eK2y48OtuarEDUnTprNBW3ctT8yHiOhvmeS3DzAVG6gI0VCvMkydz6UdlXlYNWIPqGD0SUYRQ==";
+        url = "https://registry.npmjs.org/bitcoinjs-lib/-/bitcoinjs-lib-6.1.2.tgz";
+        sha512 = "aifdzAGDm/CnpV3ZFNrATC3an5IGoz9PB1z7IMmthEIwB11AOSPl2lV+o5E26wAR2pVLFn1oC8///r0g3tFfbw==";
       };
     };
-    "bitcoinjs-lib-6.1.2" = {
+    "bitcoinjs-lib-6.1.3" = {
       name = "bitcoinjs-lib";
       packageName = "bitcoinjs-lib";
-      version = "6.1.2";
+      version = "6.1.3";
       src = fetchurl {
-        url = "https://registry.npmjs.org/bitcoinjs-lib/-/bitcoinjs-lib-6.1.2.tgz";
-        sha512 = "aifdzAGDm/CnpV3ZFNrATC3an5IGoz9PB1z7IMmthEIwB11AOSPl2lV+o5E26wAR2pVLFn1oC8///r0g3tFfbw==";
+        url = "https://registry.npmjs.org/bitcoinjs-lib/-/bitcoinjs-lib-6.1.3.tgz";
+        sha512 = "TYXs/Qf+GNk2nnsB9HrXWqzFuEgCg0Gx+v3UW3B8VuceFHXVvhT+7hRnTSvwkX0i8rz2rtujeU6gFaDcFqYFDw==";
       };
     };
     "bitfield-0.1.0" = {
@@ -22073,13 +22082,13 @@ let
         sha512 = "bsTwuIg/BZZK/vreVTYYbSWoe2F+71P7K5QGEX+pT250DZbfU1MQ5prOKpPR+LL6uWKK3KMwMCAS74QB3Um1uw==";
       };
     };
-    "caniuse-lite-1.0.30001498" = {
+    "caniuse-lite-1.0.30001502" = {
       name = "caniuse-lite";
       packageName = "caniuse-lite";
-      version = "1.0.30001498";
+      version = "1.0.30001502";
       src = fetchurl {
-        url = "https://registry.npmjs.org/caniuse-lite/-/caniuse-lite-1.0.30001498.tgz";
-        sha512 = "LFInN2zAwx3ANrGCDZ5AKKJroHqNKyjXitdV5zRIVIaQlXKj3GmxUKagoKsjqUfckpAObPCEWnk5EeMlyMWcgw==";
+        url = "https://registry.npmjs.org/caniuse-lite/-/caniuse-lite-1.0.30001502.tgz";
+        sha512 = "AZ+9tFXw1sS0o0jcpJQIXvFTOB/xGiQ4OQ2t98QX3NDn2EZTSRBC801gxrsGgViuq2ak/NLkNgSNEPtCr5lfKg==";
       };
     };
     "canvas-2.11.2" = {
@@ -22271,13 +22280,13 @@ let
         sha512 = "Ked56siS41Xhx6P+oSRl142bmZuOd/hGCdVDgJdAnI+yu120u+XgIleiYjVOH6ycxF5tzR5X91nFmhHvLupKcg==";
       };
     };
-    "cdk8s-plus-25-2.8.21" = {
+    "cdk8s-plus-25-2.8.25" = {
       name = "cdk8s-plus-25";
       packageName = "cdk8s-plus-25";
-      version = "2.8.21";
+      version = "2.8.25";
       src = fetchurl {
-        url = "https://registry.npmjs.org/cdk8s-plus-25/-/cdk8s-plus-25-2.8.21.tgz";
-        sha512 = "uZmNb/snctQ4sqCg9sdpT0iMCQc0I+eIar9eFDmhAgDC3P0vOXXltFb9xXYX62ScDCxLlV2lgImGaCaIEXMpMw==";
+        url = "https://registry.npmjs.org/cdk8s-plus-25/-/cdk8s-plus-25-2.8.25.tgz";
+        sha512 = "zFSSayiOBzM9atRdXpBySB/fStZi4usymzIwI8J+3mF6BvuFKUTlbqtBVMjs1ToSbT9Pl1qu/idXkPBZ0t9vPw==";
       };
     };
     "cdktf-0.16.3" = {
@@ -25079,13 +25088,13 @@ let
         sha512 = "xFxOwqIzR/e1k1gLiWEophSCMqXcwVHIH7akf7b/vxcUeGunlj3hvZaaqxwHsTgn+IndtkQJgSztIDWeumWJDQ==";
       };
     };
-    "constructs-10.2.48" = {
+    "constructs-10.2.50" = {
       name = "constructs";
       packageName = "constructs";
-      version = "10.2.48";
+      version = "10.2.50";
       src = fetchurl {
-        url = "https://registry.npmjs.org/constructs/-/constructs-10.2.48.tgz";
-        sha512 = "fmIEjpcAsQcdRZYWMtvI2vSYrCqO52/Yy22lyR1QUlrOM6V24WQSZtO1fRNF1ywNW9CRNH3ycLL8IRiWOxxPPQ==";
+        url = "https://registry.npmjs.org/constructs/-/constructs-10.2.50.tgz";
+        sha512 = "uDWTvkHgkyLLwPTtHYnmEjUNwhgS22JUaATl7+kkDa3yZnvQb8vGsiO/UvVIOmpOzK2T2TGQ2L+SJZlf+exa7w==";
       };
     };
     "consume-http-header-1.0.0" = {
@@ -25746,22 +25755,22 @@ let
         sha512 = "VG23vuEisJNkGl6XQmFJd3rEG/so/CNatqeE+7uZAwTSwFeB/qaO0be8xZYUNWprJ/GIwL8aMt9cj1kvbpTZhg==";
       };
     };
-    "core-js-3.30.2" = {
+    "core-js-3.31.0" = {
       name = "core-js";
       packageName = "core-js";
-      version = "3.30.2";
+      version = "3.31.0";
       src = fetchurl {
-        url = "https://registry.npmjs.org/core-js/-/core-js-3.30.2.tgz";
-        sha512 = "uBJiDmwqsbJCWHAwjrx3cvjbMXP7xD72Dmsn5LOJpiRmE3WbBbN5rCqQ2Qh6Ek6/eOrjlWngEynBWo4VxerQhg==";
+        url = "https://registry.npmjs.org/core-js/-/core-js-3.31.0.tgz";
+        sha512 = "NIp2TQSGfR6ba5aalZD+ZQ1fSxGhDo/s1w0nx3RYzf2pnJxt7YynxFlFScP6eV7+GZsKO95NSjGxyJsU3DZgeQ==";
       };
     };
-    "core-js-compat-3.30.2" = {
+    "core-js-compat-3.31.0" = {
       name = "core-js-compat";
       packageName = "core-js-compat";
-      version = "3.30.2";
+      version = "3.31.0";
       src = fetchurl {
-        url = "https://registry.npmjs.org/core-js-compat/-/core-js-compat-3.30.2.tgz";
-        sha512 = "nriW1nuJjUgvkEjIot1Spwakz52V9YkYHZAQG6A1eCgC8AA1p0zngrQEP9R0+V6hji5XilWKG1Bd0YRppmGimA==";
+        url = "https://registry.npmjs.org/core-js-compat/-/core-js-compat-3.31.0.tgz";
+        sha512 = "hM7YCu1cU6Opx7MXNu0NuumM0ezNeAeRKadixyiQELWY3vT3De9S4J5ZBMraWV2vZnrE1Cirl0GtFtDtMUXzPw==";
       };
     };
     "core-util-is-1.0.2" = {
@@ -31248,13 +31257,13 @@ let
         sha512 = "1HQ2M2sPtxwnvOvT1ZClHyQDiggdNjURWpY2we6aMKCQiUVxTmVs2UYPLIrD84sS+kMdUwfBSylbJPwNnBrnHQ==";
       };
     };
-    "es-module-lexer-1.2.1" = {
+    "es-module-lexer-1.3.0" = {
       name = "es-module-lexer";
       packageName = "es-module-lexer";
-      version = "1.2.1";
+      version = "1.3.0";
       src = fetchurl {
-        url = "https://registry.npmjs.org/es-module-lexer/-/es-module-lexer-1.2.1.tgz";
-        sha512 = "9978wrXM50Y4rTMmW5kXIC09ZdXQZqkE4mxhwkd8VbzsGkXGPgV4zWuqQJgCEzYngdo2dYDa0l8xhX4fkSwJSg==";
+        url = "https://registry.npmjs.org/es-module-lexer/-/es-module-lexer-1.3.0.tgz";
+        sha512 = "vZK7T0N2CBmBOixhmjdqx2gWVbFZ4DXZ/NyRMZVlJXPa7CyFS+/a4QQsDGDQy9ZfEzxFuNEsMLeQJnKP2p5/JA==";
       };
     };
     "es-set-tostringtag-2.0.1" = {
@@ -39394,13 +39403,13 @@ let
         sha512 = "Br4ifmjQojUP4EmHnRBoUIYcZ9J7M4bTMcm7u6xoIAIuq2Nte4TzXX0533owvkQKQD1WeMTTTyD4Ni4QKxS0Bg==";
       };
     };
-    "html-webpack-plugin-5.5.2" = {
+    "html-webpack-plugin-5.5.3" = {
       name = "html-webpack-plugin";
       packageName = "html-webpack-plugin";
-      version = "5.5.2";
+      version = "5.5.3";
       src = fetchurl {
-        url = "https://registry.npmjs.org/html-webpack-plugin/-/html-webpack-plugin-5.5.2.tgz";
-        sha512 = "2KsxTJQmtqsT1JGaZJmoMW25wpC0HM9gpW3jH/UMH62To0UKlzRUbJ/FtQNhZ0gd4gWMoetEYkyG8FMNqEO66Q==";
+        url = "https://registry.npmjs.org/html-webpack-plugin/-/html-webpack-plugin-5.5.3.tgz";
+        sha512 = "6YrDKTuqaP/TquFH7h4srYWsZx+x6k6+FbsTm0ziCwGHDP78Unr1r9F/H4+sGmMbX08GQcJ+K64x55b+7VM/jg==";
       };
     };
     "html-whitespace-sensitive-tag-names-1.0.3" = {
@@ -39466,15 +39475,6 @@ let
         sha512 = "hBxEg3CYXe+rPIua8ETe7tmG3XDn9B0edOE/e9wH2nLczxzgdu0m0aNHY+5wFZiviLWLdANPJTssa92dMcXQ5Q==";
       };
     };
-    "htmlparser2-5.0.1" = {
-      name = "htmlparser2";
-      packageName = "htmlparser2";
-      version = "5.0.1";
-      src = fetchurl {
-        url = "https://registry.npmjs.org/htmlparser2/-/htmlparser2-5.0.1.tgz";
-        sha512 = "vKZZra6CSe9qsJzh0BjBGXo8dvzNsq/oGvsjfRdOrrryfeD9UOBEEQdeoqCRmKZchF5h2zOBMQ6YuQ0uRUmdbQ==";
-      };
-    };
     "htmlparser2-6.1.0" = {
       name = "htmlparser2";
       packageName = "htmlparser2";
@@ -44281,22 +44281,22 @@ let
         sha512 = "9yMTijjLoINcrhzA+r96zAPAEvVNXRqKei5SOP+ScmGKhPZ1/fYb7Z3+Unr3VWkWgUtVaiqUZTxAvVUAQHo/Pg==";
       };
     };
-    "jsii-rosetta-5.1.0" = {
+    "jsii-rosetta-5.1.1" = {
       name = "jsii-rosetta";
       packageName = "jsii-rosetta";
-      version = "5.1.0";
+      version = "5.1.1";
       src = fetchurl {
-        url = "https://registry.npmjs.org/jsii-rosetta/-/jsii-rosetta-5.1.0.tgz";
-        sha512 = "5n4XGD8yBVJcvjq0QLpnspEx8N6KUvopM2kVDgWLApry50rXbRHSiH3Tmb5LUJKA/s3IJrexNRwYBAcPNl4h+A==";
+        url = "https://registry.npmjs.org/jsii-rosetta/-/jsii-rosetta-5.1.1.tgz";
+        sha512 = "qoDOgSarohafFB2Om+XfhmhOz3QXjCobSGUT4XMoT8m6H4L9p/fhkYxf51nBitXT62wjQk2VcZm9EWqrHX9uYQ==";
       };
     };
-    "jsii-srcmak-0.1.924" = {
+    "jsii-srcmak-0.1.926" = {
       name = "jsii-srcmak";
       packageName = "jsii-srcmak";
-      version = "0.1.924";
+      version = "0.1.926";
       src = fetchurl {
-        url = "https://registry.npmjs.org/jsii-srcmak/-/jsii-srcmak-0.1.924.tgz";
-        sha512 = "39IwVZriNRYpFA/PVZWU062qvRxWu+huXEWxrqwwqilijys+QgokpYifLvDFS7XdwgIdtAlDL4aiochvUERNUw==";
+        url = "https://registry.npmjs.org/jsii-srcmak/-/jsii-srcmak-0.1.926.tgz";
+        sha512 = "z2I0vOg93q06SM3kMLEukmTRQPGicxHr1dOoEQ8lAqF6eCr1/geGb/zsNsFpm/UPcZofA6fQuTLlja7UsKatFw==";
       };
     };
     "json-bigint-1.0.0" = {
@@ -44659,13 +44659,13 @@ let
         sha512 = "ZClg6AaYvamvYEE82d3Iyd3vSSIjQ+odgjaTzRuO3s7toCdFKczob2i0zCh7JE8kWn17yvAWhUVxvqGwUalsRA==";
       };
     };
-    "json2jsii-0.3.362" = {
+    "json2jsii-0.3.364" = {
       name = "json2jsii";
       packageName = "json2jsii";
-      version = "0.3.362";
+      version = "0.3.364";
       src = fetchurl {
-        url = "https://registry.npmjs.org/json2jsii/-/json2jsii-0.3.362.tgz";
-        sha512 = "ySSXnfHYvdw8wqR4suEvz7po+jIFi1wf25vwL0OHXGtcqiqkH60gkAIOPBZ2p/ERDmL9uup1LMJWbvw5+ES3Rw==";
+        url = "https://registry.npmjs.org/json2jsii/-/json2jsii-0.3.364.tgz";
+        sha512 = "Q37yMl6S5mQN9oUs0/BXEaOYz1wbkiZHHDf82lO9f40eC2z4fKlSAjtPphaUowmlgot0kscheIpf/PwbYv9hRQ==";
       };
     };
     "json3-3.2.6" = {
@@ -45028,15 +45028,6 @@ let
         sha512 = "cnpQrXvFSLdsR9KR5/x7zdf6c3m8IhZfZzSblFEHSqBaVwD2nvJ4CuCKLyvKvwBgZm08CgfSoiTBQLm5WW9hGw==";
       };
     };
-    "juice-8.1.0" = {
-      name = "juice";
-      packageName = "juice";
-      version = "8.1.0";
-      src = fetchurl {
-        url = "https://registry.npmjs.org/juice/-/juice-8.1.0.tgz";
-        sha512 = "FLzurJrx5Iv1e7CfBSZH68dC04EEvXvvVvPYB7Vx1WAuhCp1ZPIMtqxc+WTWxVkpTIC2Ach/GAv0rQbtGf6YMA==";
-      };
-    };
     "junk-1.0.3" = {
       name = "junk";
       packageName = "junk";
@@ -46315,22 +46306,13 @@ let
         sha512 = "vkjo1vor1WNAEE/CkU9MDCj6soOszsBmLrpqBD+EN5YT+7B9twp+xkETulgFCPyF/Nb7ftA7ijiMH9Wq2UP4ew==";
       };
     };
-    "lightning-9.4.0" = {
+    "lightning-9.5.1" = {
       name = "lightning";
       packageName = "lightning";
-      version = "9.4.0";
-      src = fetchurl {
-        url = "https://registry.npmjs.org/lightning/-/lightning-9.4.0.tgz";
-        sha512 = "jL7WsbOqAQDoRYBZmuRHyy1HISgRp8rdYK8m0OWVYjMtfdJGRE40cILkfz+VpPFJK03dvJIq66Mgo7fD2oWZHg==";
-      };
-    };
-    "lightning-9.5.0" = {
-      name = "lightning";
-      packageName = "lightning";
-      version = "9.5.0";
+      version = "9.5.1";
       src = fetchurl {
-        url = "https://registry.npmjs.org/lightning/-/lightning-9.5.0.tgz";
-        sha512 = "Sr+4Ma1TZpg6CV5yGTvhWUpzWsVU8BhVM0dzx1403Qb5eX1hSoX/uuNUAl7pwR+zKJ8T2fousfV6uasn4rm8sQ==";
+        url = "https://registry.npmjs.org/lightning/-/lightning-9.5.1.tgz";
+        sha512 = "6RPWawk44WDZACixd1gJiPG6dOnLBiyjuUKg8Gt49++2Q51s3Uxbz7B8jJ3x/HJ7+ZzoMYCmscvF2eqZMr1Bvw==";
       };
     };
     "lightningcss-1.21.0" = {
@@ -46693,22 +46675,13 @@ let
         sha512 = "8OhCO8o3bzbMzd1fTBSH95YDhx8e9v0xv4MnAl1UIMLkWpMY8EubBwtbLGwKcXumMMdLMUDXsfkKjwnlvtTMRw==";
       };
     };
-    "ln-service-56.4.0" = {
+    "ln-service-56.5.1" = {
       name = "ln-service";
       packageName = "ln-service";
-      version = "56.4.0";
+      version = "56.5.1";
       src = fetchurl {
-        url = "https://registry.npmjs.org/ln-service/-/ln-service-56.4.0.tgz";
-        sha512 = "F/5xoYTcZcCLCzAskDVRCulPoOGBB4h+kc0lNfq9htV4c49J3ocxPQmtgCYgXrkUYNVw3kiCDU7AniC3YPJQNA==";
-      };
-    };
-    "ln-service-56.5.0" = {
-      name = "ln-service";
-      packageName = "ln-service";
-      version = "56.5.0";
-      src = fetchurl {
-        url = "https://registry.npmjs.org/ln-service/-/ln-service-56.5.0.tgz";
-        sha512 = "dvU8qt8Ll8W91/xtsrfOWJp4JV2P6NxSYoj8Yyx3PfNNceDG3KoPeAIevhIE4Qd5z5v2lclusUwYhGOtYd8W+w==";
+        url = "https://registry.npmjs.org/ln-service/-/ln-service-56.5.1.tgz";
+        sha512 = "R5CTDTW9A01h+7ekFv6nRtBEbMZSwUGiNx73DoyDVeYpp16AvSxZMmSpEhK9SxmUOVzD+ciwMblSrx9/KcPkRQ==";
       };
     };
     "ln-sync-4.2.0" = {
@@ -46747,13 +46720,13 @@ let
         sha512 = "y4PedzCTMbOqa6cV2t6VW1ndxeimu5yUAvNJruPoXGblfBYthnSBQwI/2m/GG7XHBFZdkZ3OtAIyaZq9SoBiwA==";
       };
     };
-    "ln-sync-5.2.1" = {
+    "ln-sync-5.2.2" = {
       name = "ln-sync";
       packageName = "ln-sync";
-      version = "5.2.1";
+      version = "5.2.2";
       src = fetchurl {
-        url = "https://registry.npmjs.org/ln-sync/-/ln-sync-5.2.1.tgz";
-        sha512 = "liKRpAtegzwhZ3ZTXlxKupMtYuXcrD7pdL76cbn4h3oTc+D1Zs/3X+O6grdlZAY3yIQP5NinTgqVKhrcTg1G9g==";
+        url = "https://registry.npmjs.org/ln-sync/-/ln-sync-5.2.2.tgz";
+        sha512 = "eBinoGQoz4juiOknmfDe5Y0lqMlZ7WohltPB9bNOCvRvSxWbdMZtTaLMVoyVe6bTVPBoxcwnDTzykuZusjGyBg==";
       };
     };
     "ln-telegram-4.6.1" = {
@@ -49529,13 +49502,13 @@ let
         sha512 = "ASAzqpODstu/Qsk0xW5BPgWnK/qjpBQ4e7IpsSvvFXcfYIjanLTdwFRJK1SIEEh0fGSMKXcJf/qhaZYHyME0wA==";
       };
     };
-    "markdownlint-cli2-0.8.0" = {
+    "markdownlint-cli2-0.8.1" = {
       name = "markdownlint-cli2";
       packageName = "markdownlint-cli2";
-      version = "0.8.0";
+      version = "0.8.1";
       src = fetchurl {
-        url = "https://registry.npmjs.org/markdownlint-cli2/-/markdownlint-cli2-0.8.0.tgz";
-        sha512 = "HCRZPTTM5MS3O1fmZnuK+jAGXDrSmsE8KBcdfdoTHYMq7iGv0IGb5A/rOiQ1lgBuDAVN8cypqrAnMEpCfKak+w==";
+        url = "https://registry.npmjs.org/markdownlint-cli2/-/markdownlint-cli2-0.8.1.tgz";
+        sha512 = "y0Siwt+RApKxSSb0CT9p7z1DcAO+ncjrB9IpC/jflJRIet4namCFmxLTbfBBQdPF6EntPk5yyXKe7vcoPGlnXw==";
       };
     };
     "markdownlint-cli2-formatter-default-0.0.4" = {
@@ -50402,15 +50375,6 @@ let
         sha512 = "S3UwM3yj5mtUSEfP41UZmt/0SCoVYUcU1rkXv+BQ5Ig8ndL4sPoJNBUJERafdPb5jjHJGuMgytgKvKIf58XNBw==";
       };
     };
-    "mensch-0.3.4" = {
-      name = "mensch";
-      packageName = "mensch";
-      version = "0.3.4";
-      src = fetchurl {
-        url = "https://registry.npmjs.org/mensch/-/mensch-0.3.4.tgz";
-        sha512 = "IAeFvcOnV9V0Yk+bFhYR07O3yNina9ANIN5MoXBKYJ/RLYPurd2d0yw14MDhpr9/momp0WofT1bPUh3hkzdi/g==";
-      };
-    };
     "meow-10.1.5" = {
       name = "meow";
       packageName = "meow";
@@ -54543,13 +54507,13 @@ let
         sha512 = "KGvQ0cB70AQfg107Xvs/Fbu+dGmZoTRJp2TaPwcwQm3/7PteUyN2BCgk8KBMPGBUXZdVwyWS8fDCGFygBm19UQ==";
       };
     };
-    "np-8.0.2" = {
+    "np-8.0.4" = {
       name = "np";
       packageName = "np";
-      version = "8.0.2";
+      version = "8.0.4";
       src = fetchurl {
-        url = "https://registry.npmjs.org/np/-/np-8.0.2.tgz";
-        sha512 = "mkQB4rEx736mbOd8gq4DfTW/Oh11CplO44AalimMehT7EKJB1vht50DdzpsXL78qPbzjPnnP7JddS179dbsAJg==";
+        url = "https://registry.npmjs.org/np/-/np-8.0.4.tgz";
+        sha512 = "a4s1yESHcIwsrk/oaTekfbhb1R/2z2yyfVLX6Atl54w/9+QR01qeYyK3vMWgJ0UY+kYsGzQXausgvUX0pkmIMg==";
       };
     };
     "npm-2.15.12" = {
@@ -56704,6 +56668,15 @@ let
         sha512 = "yqz2Wi4fiFRpMmK0L2pGAU49naSUaP23fFIQL2Y6YT+qDGPoFwpvgQM/wzc6F8JoenUkIlAFa4Ql7NguXBxI7w==";
       };
     };
+    "p-timeout-6.1.2" = {
+      name = "p-timeout";
+      packageName = "p-timeout";
+      version = "6.1.2";
+      src = fetchurl {
+        url = "https://registry.npmjs.org/p-timeout/-/p-timeout-6.1.2.tgz";
+        sha512 = "UbD77BuZ9Bc9aABo74gfXhNvzC9Tx7SxtHSh1fxvx3jTLLYvmVhiQZZrJzqqU0jKbN32kb5VOKiLEQI/3bIjgQ==";
+      };
+    };
     "p-transform-1.3.0" = {
       name = "p-transform";
       packageName = "p-transform";
@@ -66199,13 +66172,13 @@ let
         sha512 = "uKxbd0IhMZOhjAiD5oAFp7BqvkA4Dv47qpOCtaNvng4HBwdbWtdOh8f5nZNuk2rp51PMGk3bzfWu5oayNEuYnw==";
       };
     };
-    "rollup-3.24.1" = {
+    "rollup-3.25.1" = {
       name = "rollup";
       packageName = "rollup";
-      version = "3.24.1";
+      version = "3.25.1";
       src = fetchurl {
-        url = "https://registry.npmjs.org/rollup/-/rollup-3.24.1.tgz";
-        sha512 = "REHe5dx30ERBRFS0iENPHy+t6wtSEYkjrhwNsLyh3qpRaZ1+aylvMUdMBUHWUD/RjjLmLzEvY8Z9XRlpcdIkHA==";
+        url = "https://registry.npmjs.org/rollup/-/rollup-3.25.1.tgz";
+        sha512 = "tywOR+rwIt5m2ZAWSe5AIJcTat8vGlnPFAv15ycCrw33t6iFsXZ6mzHVFh2psSjxQPmI+xgzMZZizUAukBI4aQ==";
       };
     };
     "rollup-plugin-inject-3.0.2" = {
@@ -68440,15 +68413,6 @@ let
         sha512 = "VZBmZP8WU3sMOZm1bdgTadsQbcscK0UM8oKxKVBs4XAhUo2Xxzm/OFMGBkPusxw9xL3Uy8LrzEqGqJhclsr0yA==";
       };
     };
-    "slick-1.12.2" = {
-      name = "slick";
-      packageName = "slick";
-      version = "1.12.2";
-      src = fetchurl {
-        url = "https://registry.npmjs.org/slick/-/slick-1.12.2.tgz";
-        sha512 = "4qdtOGcBjral6YIBCWJ0ljFSKNLz9KkhbWtuGvUyRowl1kxfuE1x/Z/aJcaiilpb3do9bl5K7/1h9XC5wWpY/A==";
-      };
-    };
     "slide-1.1.6" = {
       name = "slide";
       packageName = "slide";
@@ -70870,13 +70834,13 @@ let
         sha512 = "Mcc5wHehp9aXz1ax6bZUyY5afg9u2rv5cqQI3mRrYkGC8rW2hM02jWuwjtL++LS5qinSyhj2QfLyNsuc+VsExg==";
       };
     };
-    "streamx-2.14.0" = {
+    "streamx-2.14.1" = {
       name = "streamx";
       packageName = "streamx";
-      version = "2.14.0";
+      version = "2.14.1";
       src = fetchurl {
-        url = "https://registry.npmjs.org/streamx/-/streamx-2.14.0.tgz";
-        sha512 = "Xu53ZdSG4F+zVZug4JCNm7h2OkQlieUFySswcHuW00WbKmhNkAXjme7535aNEQNz7iINfC5PLNvvaGBFlpzoJA==";
+        url = "https://registry.npmjs.org/streamx/-/streamx-2.14.1.tgz";
+        sha512 = "Zt63KGejYaQIbZOlJeILKJxmzKJDQA6gLn1W0Fuiz7O4kTorbIQ3jhf57euOzuNAS0Y1BBP1HzGdI8bcf6bTNg==";
       };
     };
     "strftime-0.10.2" = {
@@ -72968,13 +72932,13 @@ let
         sha512 = "4GnLC0x667eJG0ewJTa6z/yXrbLGv80D9Ru6HIpCQmO+Q4PfEtBFi0ObSckqwL6VyQv/7ENJieXHo2ANmdQwgw==";
       };
     };
-    "terser-5.17.7" = {
+    "terser-5.18.0" = {
       name = "terser";
       packageName = "terser";
-      version = "5.17.7";
+      version = "5.18.0";
       src = fetchurl {
-        url = "https://registry.npmjs.org/terser/-/terser-5.17.7.tgz";
-        sha512 = "/bi0Zm2C6VAexlGgLlVxA0P2lru/sdLyfCVaRMfKVo9nWxbmz7f/sD8VPybPeSUJaJcwmCJis9pBIhcVcG1QcQ==";
+        url = "https://registry.npmjs.org/terser/-/terser-5.18.0.tgz";
+        sha512 = "pdL757Ig5a0I+owA42l6tIuEycRuM7FPY4n62h44mRLRfnOxJkkOHd6i89dOpwZlpF6JXBwaAHF6yWzFrt+QyA==";
       };
     };
     "terser-webpack-plugin-1.4.5" = {
@@ -74669,13 +74633,13 @@ let
         sha512 = "C3TaO7K81YvjCgQH9Q1S3R3P3BtN3RIM8n+OvX4il1K1zgE8ZhI0op7kClgkxtutIE8hQrcrHBXvIheqKUUCxw==";
       };
     };
-    "tuf-js-1.1.6" = {
+    "tuf-js-1.1.7" = {
       name = "tuf-js";
       packageName = "tuf-js";
-      version = "1.1.6";
+      version = "1.1.7";
       src = fetchurl {
-        url = "https://registry.npmjs.org/tuf-js/-/tuf-js-1.1.6.tgz";
-        sha512 = "CXwFVIsXGbVY4vFiWF7TJKWmlKJAT8TWkH4RmiohJRcDJInix++F0dznDmoVbtJNzZ8yLprKUG4YrDIhv3nBMg==";
+        url = "https://registry.npmjs.org/tuf-js/-/tuf-js-1.1.7.tgz";
+        sha512 = "i3P9Kgw3ytjELUfpuKVDNBJvk4u5bXL6gskv572mcevPbSKCV3zt3djhmlEQ65yERjIbOSncy7U4cQJaB1CBCg==";
       };
     };
     "tumblr-0.4.1" = {
@@ -75002,15 +74966,6 @@ let
         sha512 = "RAH822pAdBgcNMAfWnCBU3CFZcfZ/i1eZjwFU/dsLKumyuuP3niueg2UAukXYF0E2AAoc82ZSSf9J0WQBinzHA==";
       };
     };
-    "type-fest-3.11.0" = {
-      name = "type-fest";
-      packageName = "type-fest";
-      version = "3.11.0";
-      src = fetchurl {
-        url = "https://registry.npmjs.org/type-fest/-/type-fest-3.11.0.tgz";
-        sha512 = "JaPw5U9ixP0XcpUbQoVSbxSDcK/K4nww20C3kjm9yE6cDRRhptU28AH60VWf9ltXmCrIfIbtt9J+2OUk2Uqiaw==";
-      };
-    };
     "type-fest-3.11.1" = {
       name = "type-fest";
       packageName = "type-fest";
@@ -75227,13 +75182,13 @@ let
         sha512 = "XH627E9vkeqhlZFQuL+UsyAXEnibT0kWR2FWONlr4sTjvxyJYnyefgrkyECLzM5NenmKzRAy2rR/OlYLA1HkZw==";
       };
     };
-    "typescript-5.2.0-dev.20230610" = {
+    "typescript-5.2.0-dev.20230612" = {
       name = "typescript";
       packageName = "typescript";
-      version = "5.2.0-dev.20230610";
+      version = "5.2.0-dev.20230612";
       src = fetchurl {
-        url = "https://registry.npmjs.org/typescript/-/typescript-5.2.0-dev.20230610.tgz";
-        sha512 = "xeq9aV0oQjWBJAeUfg5MOkBuPvc5iYRgXGFoKPNxPpvum+0ttNDF4azQdfIggbe3TmGE6tInT969gQ/v6EKflQ==";
+        url = "https://registry.npmjs.org/typescript/-/typescript-5.2.0-dev.20230612.tgz";
+        sha512 = "f7THkvy028PZE2G7zoA0hnJZJHjE0u/de8+Izzn4C1Oaz13Lm0ll9fSqcnfTw0JlmIc68YqrwC/z0s8IW0E3Cw==";
       };
     };
     "typescript-auto-import-cache-0.2.1" = {
@@ -76892,6 +76847,15 @@ let
         sha512 = "kbailJa29QrtXnxgq+DdCEGlbTeYM2eJUxsz6vjZavrCYPMIFHMKQmSKYAIuUK2i7hgPm28a8piX5NTUtM/LKQ==";
       };
     };
+    "url-0.11.1" = {
+      name = "url";
+      packageName = "url";
+      version = "0.11.1";
+      src = fetchurl {
+        url = "https://registry.npmjs.org/url/-/url-0.11.1.tgz";
+        sha512 = "rWS3H04/+mzzJkv0eZ7vEDGiQbgquI1fGfOad6zKvgYQi1SzMmhl7c/DdRGxhaWrVH6z0qWITo8rpnxK/RfEhA==";
+      };
+    };
     "url-join-0.0.1" = {
       name = "url-join";
       packageName = "url-join";
@@ -77450,15 +77414,6 @@ let
         sha512 = "sgECfZthyaCKW10N0fm27cg8HYTFK5qMWgypqkXMQ4Wbl/zZKx7xZICgcoxIIE+WFAP/MBL2EFwC/YvLxw3Zeg==";
       };
     };
-    "valid-data-url-3.0.1" = {
-      name = "valid-data-url";
-      packageName = "valid-data-url";
-      version = "3.0.1";
-      src = fetchurl {
-        url = "https://registry.npmjs.org/valid-data-url/-/valid-data-url-3.0.1.tgz";
-        sha512 = "jOWVmzVceKlVVdwjNSenT4PbGghU0SBIizAev8ofZVgivk/TVHXSbNL8LP6M3spZvkR9/QolkyJavGSX5Cs0UA==";
-      };
-    };
     "valid-identifier-0.0.2" = {
       name = "valid-identifier";
       packageName = "valid-identifier";
@@ -79052,13 +79007,13 @@ let
         sha512 = "qh3VhDLeh773wjgNTl7ss0VejY9bMMa0GoDG2fQVyDzRFdiU3L7fw74tWZDHNQXdZqxO3EveQroa9ct39D2nqg==";
       };
     };
-    "vue-eslint-parser-9.3.0" = {
+    "vue-eslint-parser-9.3.1" = {
       name = "vue-eslint-parser";
       packageName = "vue-eslint-parser";
-      version = "9.3.0";
+      version = "9.3.1";
       src = fetchurl {
-        url = "https://registry.npmjs.org/vue-eslint-parser/-/vue-eslint-parser-9.3.0.tgz";
-        sha512 = "48IxT9d0+wArT1+3wNIy0tascRoywqSUe2E1YalIC1L8jsUGe5aJQItWfRok7DVFGz3UYvzEI7n5wiTXsCMAcQ==";
+        url = "https://registry.npmjs.org/vue-eslint-parser/-/vue-eslint-parser-9.3.1.tgz";
+        sha512 = "Clr85iD2XFZ3lJ52/ppmUDG/spxQu6+MAeHXjjyI4I1NUYZ9xmenQp4N0oaHJhrA8OOxltCVxMRfANGa70vU0g==";
       };
     };
     "vue-onsenui-helper-json-1.0.2" = {
@@ -79322,15 +79277,6 @@ let
         sha512 = "2njbTqZ6Q7ZqqK14YpK1GGmaZs3NmuGYF5b7abCXulUIWFSlSYcZ3NBJQRFcMiQDceD7vQknb8FUuvI1F7Qe/g==";
       };
     };
-    "web-resource-inliner-6.0.1" = {
-      name = "web-resource-inliner";
-      packageName = "web-resource-inliner";
-      version = "6.0.1";
-      src = fetchurl {
-        url = "https://registry.npmjs.org/web-resource-inliner/-/web-resource-inliner-6.0.1.tgz";
-        sha512 = "kfqDxt5dTB1JhqsCUQVFDj0rmY+4HLwGQIsLPbyrsN9y9WV/1oFDSx3BQ4GfCv9X+jVeQ7rouTqwK53rA/7t8A==";
-      };
-    };
     "web-streams-polyfill-3.2.1" = {
       name = "web-streams-polyfill";
       packageName = "web-streams-polyfill";
@@ -82077,13 +82023,13 @@ let
         sha512 = "m46AKbrzKVzOzs/DZgVnG5H55N1sv1M8qZU3A8RIKbs3mrACDNeIOeilDymVb2HdmP8uwshOCF4uJ8uM9rCqJw==";
       };
     };
-    "zwave-js-10.23.2" = {
+    "zwave-js-10.23.3" = {
       name = "zwave-js";
       packageName = "zwave-js";
-      version = "10.23.2";
+      version = "10.23.3";
       src = fetchurl {
-        url = "https://registry.npmjs.org/zwave-js/-/zwave-js-10.23.2.tgz";
-        sha512 = "oGDRbogmqFiAKjp4rE46wVZdFSxbsnN5TkvscaFG/79OT2IGC/t6sdk1iA2Ieg5rFxJJSm7vhoW+76kLwA+r+g==";
+        url = "https://registry.npmjs.org/zwave-js/-/zwave-js-10.23.3.tgz";
+        sha512 = "7Vh67Z8226ie0qx27BPigbYrJvhwL/SAZt6FC0RPQgEexYp1C64atL8La7Q6xAVELet+kD1WUotyQX0ydAsFjw==";
       };
     };
     "zwitch-1.0.5" = {
@@ -82454,7 +82400,7 @@ in
       sources."tmp-0.0.33"
       sources."to-regex-range-5.0.1"
       sources."tslib-2.5.3"
-      (sources."tuf-js-1.1.6" // {
+      (sources."tuf-js-1.1.7" // {
         dependencies = [
           sources."make-fetch-happen-11.1.1"
           sources."minipass-fetch-3.0.3"
@@ -82647,7 +82593,7 @@ in
       sources."balanced-match-1.0.2"
       sources."brace-expansion-1.1.11"
       sources."browserslist-4.21.7"
-      sources."caniuse-lite-1.0.30001498"
+      sources."caniuse-lite-1.0.30001502"
       sources."chalk-2.4.2"
       sources."color-convert-1.9.3"
       sources."color-name-1.1.3"
@@ -82805,7 +82751,7 @@ in
       sources."bytes-3.1.2"
       sources."cache-content-type-1.0.1"
       sources."call-bind-1.0.2"
-      sources."caniuse-lite-1.0.30001498"
+      sources."caniuse-lite-1.0.30001502"
       sources."canvas-2.11.2"
       (sources."chalk-4.1.2" // {
         dependencies = [
@@ -83202,13 +83148,13 @@ in
       sources."@swc/core-win32-ia32-msvc-1.3.62"
       sources."@swc/core-win32-x64-msvc-1.3.62"
       sources."@swc/helpers-0.5.1"
-      sources."@swc/wasm-1.3.62"
+      sources."@swc/wasm-1.3.63"
       sources."@tsconfig/node10-1.0.9"
       sources."@tsconfig/node12-1.0.11"
       sources."@tsconfig/node14-1.0.3"
       sources."@tsconfig/node16-1.0.4"
       sources."@types/minimist-1.2.2"
-      sources."@types/node-20.2.6"
+      sources."@types/node-20.3.0"
       sources."@types/normalize-package-data-2.4.1"
       sources."JSONStream-1.3.5"
       sources."acorn-8.8.2"
@@ -83593,7 +83539,7 @@ in
       sources."@types/json-schema-7.0.12"
       sources."@types/keyv-3.1.4"
       sources."@types/mime-1.3.2"
-      sources."@types/node-20.2.6"
+      sources."@types/node-20.3.0"
       sources."@types/node-fetch-2.6.4"
       sources."@types/qs-6.9.7"
       sources."@types/range-parser-1.2.4"
@@ -83605,15 +83551,15 @@ in
       sources."@types/sockjs-0.3.33"
       sources."@types/ws-8.5.5"
       sources."@types/yauzl-2.10.0"
-      sources."@typescript-eslint/types-5.59.9"
-      (sources."@typescript-eslint/typescript-estree-5.59.9" // {
+      sources."@typescript-eslint/types-5.59.11"
+      (sources."@typescript-eslint/typescript-estree-5.59.11" // {
         dependencies = [
           sources."lru-cache-6.0.0"
           sources."semver-7.5.1"
           sources."yallist-4.0.0"
         ];
       })
-      sources."@typescript-eslint/visitor-keys-5.59.9"
+      sources."@typescript-eslint/visitor-keys-5.59.11"
       sources."@webassemblyjs/ast-1.11.1"
       sources."@webassemblyjs/floating-point-hex-parser-1.11.1"
       sources."@webassemblyjs/helper-api-error-1.11.1"
@@ -83746,7 +83692,7 @@ in
       sources."call-bind-1.0.2"
       sources."call-me-maybe-1.0.2"
       sources."camel-case-4.1.2"
-      sources."caniuse-lite-1.0.30001498"
+      sources."caniuse-lite-1.0.30001502"
       sources."case-1.6.3"
       sources."chai-4.3.7"
       sources."chainsaw-0.1.0"
@@ -84053,7 +83999,7 @@ in
           sources."commander-8.3.0"
         ];
       })
-      sources."html-webpack-plugin-5.5.2"
+      sources."html-webpack-plugin-5.5.3"
       sources."htmlparser2-6.1.0"
       sources."http-cache-semantics-4.1.1"
       sources."http-deceiver-1.2.7"
@@ -84383,7 +84329,6 @@ in
       sources."pump-3.0.0"
       sources."punycode-1.4.1"
       sources."qs-6.11.2"
-      sources."querystring-0.2.0"
       sources."querystring-browser-1.0.4"
       sources."querystringify-2.2.0"
       sources."queue-microtask-1.2.3"
@@ -84508,7 +84453,7 @@ in
         ];
       })
       sources."terminal-link-2.1.1"
-      (sources."terser-5.17.7" // {
+      (sources."terser-5.18.0" // {
         dependencies = [
           sources."commander-2.20.3"
         ];
@@ -84580,11 +84525,7 @@ in
         ];
       })
       sources."urijs-1.19.11"
-      (sources."url-0.11.0" // {
-        dependencies = [
-          sources."punycode-1.3.2"
-        ];
-      })
+      sources."url-0.11.1"
       sources."url-parse-1.5.10"
       sources."url-parse-lax-3.0.0"
       sources."utf-8-validate-5.0.10"
@@ -84715,7 +84656,7 @@ in
       sources."@types/http-cache-semantics-4.0.1"
       sources."@types/keyv-3.1.4"
       sources."@types/minimist-1.2.2"
-      sources."@types/node-20.2.6"
+      sources."@types/node-20.3.0"
       sources."@types/normalize-package-data-2.4.1"
       sources."@types/responselike-1.0.0"
       sources."aggregate-error-4.0.1"
@@ -85106,7 +85047,7 @@ in
       })
       sources."normalize-package-data-5.0.0"
       sources."normalize-url-6.1.0"
-      (sources."np-8.0.2" // {
+      (sources."np-8.0.4" // {
         dependencies = [
           sources."chalk-5.2.0"
           sources."cli-width-4.0.0"
@@ -85427,7 +85368,7 @@ in
       sources."@types/markdown-it-12.2.3"
       sources."@types/mdurl-1.0.2"
       sources."@types/minimatch-5.1.2"
-      sources."@types/node-20.2.6"
+      sources."@types/node-20.3.0"
       sources."@types/tough-cookie-2.3.8"
       sources."abbrev-1.1.1"
       sources."abort-controller-3.0.0"
@@ -86331,7 +86272,7 @@ in
         ];
       })
       sources."@puppeteer/browsers-0.5.0"
-      sources."@types/node-20.2.6"
+      sources."@types/node-20.3.0"
       sources."@types/yauzl-2.10.0"
       sources."agent-base-6.0.2"
       sources."ansi-regex-5.0.1"
@@ -86598,7 +86539,7 @@ in
       sources."@types/lodash-4.14.195"
       sources."@types/minimatch-3.0.5"
       sources."@types/minimist-1.2.2"
-      sources."@types/node-20.2.6"
+      sources."@types/node-20.3.0"
       sources."@types/node-fetch-2.6.2"
       sources."@types/normalize-package-data-2.4.1"
       sources."@types/parse-json-4.0.0"
@@ -87362,10 +87303,10 @@ in
   "@shopify/cli" = nodeEnv.buildNodePackage {
     name = "_at_shopify_slash_cli";
     packageName = "@shopify/cli";
-    version = "3.46.3";
+    version = "3.46.4";
     src = fetchurl {
-      url = "https://registry.npmjs.org/@shopify/cli/-/cli-3.46.3.tgz";
-      sha512 = "mfmwjlqRUXsvPSiSkDvnG1XgZLzgPMsHgIuimqZJcA+T9onthsSe3PlX4B+GrA2eFNKo5PtIldpqkofel+W7Bw==";
+      url = "https://registry.npmjs.org/@shopify/cli/-/cli-3.46.4.tgz";
+      sha512 = "Qbp4xHpRk9WSoN1cIkc0Q/OgMnxaRw7plrMmwbAznWhhIORu+A5zRxv/EESgatRJIzpk7VWM88Ljd8qTHsUWXw==";
     };
     dependencies = [
       sources."@bugsnag/browser-7.20.2"
@@ -87409,7 +87350,7 @@ in
         ];
       })
       sources."@pnpm/npm-conf-2.2.0"
-      (sources."@shopify/cli-kit-3.46.3" // {
+      (sources."@shopify/cli-kit-3.46.4" // {
         dependencies = [
           sources."ansi-escapes-6.0.0"
           sources."ansi-regex-6.0.1"
@@ -87424,7 +87365,7 @@ in
           sources."type-fest-3.11.1"
         ];
       })
-      sources."@shopify/plugin-did-you-mean-3.46.3"
+      sources."@shopify/plugin-did-you-mean-3.46.4"
       sources."@sindresorhus/is-5.4.1"
       sources."@swc/core-1.3.62"
       sources."@swc/core-darwin-arm64-1.3.62"
@@ -87438,7 +87379,7 @@ in
       sources."@swc/core-win32-ia32-msvc-1.3.62"
       sources."@swc/core-win32-x64-msvc-1.3.62"
       sources."@swc/helpers-0.5.1"
-      sources."@swc/wasm-1.3.62"
+      sources."@swc/wasm-1.3.63"
       sources."@szmarczak/http-timer-5.0.1"
       sources."@tsconfig/node10-1.0.9"
       sources."@tsconfig/node12-1.0.11"
@@ -87447,9 +87388,9 @@ in
       sources."@types/archiver-5.3.2"
       sources."@types/cli-progress-3.11.0"
       sources."@types/http-cache-semantics-4.0.1"
-      sources."@types/node-20.2.6"
+      sources."@types/node-20.3.0"
       sources."@types/prop-types-15.7.5"
-      sources."@types/react-18.2.10"
+      sources."@types/react-18.2.11"
       sources."@types/readdir-glob-1.1.1"
       sources."@types/scheduler-0.16.3"
       sources."@types/tinycolor2-1.4.3"
@@ -88043,12 +87984,12 @@ in
       sources."@swc/core-win32-ia32-msvc-1.3.62"
       sources."@swc/core-win32-x64-msvc-1.3.62"
       sources."@swc/helpers-0.5.1"
-      sources."@swc/wasm-1.3.62"
+      sources."@swc/wasm-1.3.63"
       sources."@tsconfig/node10-1.0.9"
       sources."@tsconfig/node12-1.0.11"
       sources."@tsconfig/node14-1.0.3"
       sources."@tsconfig/node16-1.0.4"
-      sources."@types/node-20.2.6"
+      sources."@types/node-20.3.0"
       sources."acorn-8.8.2"
       sources."acorn-walk-8.2.0"
       sources."any-promise-1.3.0"
@@ -88185,12 +88126,12 @@ in
       sources."@swc/core-win32-ia32-msvc-1.3.62"
       sources."@swc/core-win32-x64-msvc-1.3.62"
       sources."@swc/helpers-0.5.1"
-      sources."@swc/wasm-1.3.62"
+      sources."@swc/wasm-1.3.63"
       sources."@tsconfig/node10-1.0.9"
       sources."@tsconfig/node12-1.0.11"
       sources."@tsconfig/node14-1.0.3"
       sources."@tsconfig/node16-1.0.4"
-      sources."@types/node-20.2.6"
+      sources."@types/node-20.3.0"
       sources."acorn-8.8.2"
       sources."acorn-walk-8.2.0"
       sources."any-promise-1.3.0"
@@ -88346,12 +88287,12 @@ in
       sources."@swc/core-win32-ia32-msvc-1.3.62"
       sources."@swc/core-win32-x64-msvc-1.3.62"
       sources."@swc/helpers-0.5.1"
-      sources."@swc/wasm-1.3.62"
+      sources."@swc/wasm-1.3.63"
       sources."@tsconfig/node10-1.0.9"
       sources."@tsconfig/node12-1.0.11"
       sources."@tsconfig/node14-1.0.3"
       sources."@tsconfig/node16-1.0.4"
-      sources."@types/node-20.2.6"
+      sources."@types/node-20.3.0"
       sources."acorn-8.8.2"
       sources."acorn-walk-8.2.0"
       sources."any-promise-1.3.0"
@@ -88488,12 +88429,12 @@ in
       sources."@swc/core-win32-ia32-msvc-1.3.62"
       sources."@swc/core-win32-x64-msvc-1.3.62"
       sources."@swc/helpers-0.5.1"
-      sources."@swc/wasm-1.3.62"
+      sources."@swc/wasm-1.3.63"
       sources."@tsconfig/node10-1.0.9"
       sources."@tsconfig/node12-1.0.11"
       sources."@tsconfig/node14-1.0.3"
       sources."@tsconfig/node16-1.0.4"
-      sources."@types/node-20.2.6"
+      sources."@types/node-20.3.0"
       sources."acorn-8.8.2"
       sources."acorn-walk-8.2.0"
       sources."any-promise-1.3.0"
@@ -88630,7 +88571,7 @@ in
       sources."@types/cacheable-request-6.0.3"
       sources."@types/http-cache-semantics-4.0.1"
       sources."@types/keyv-3.1.4"
-      sources."@types/node-20.2.6"
+      sources."@types/node-20.3.0"
       sources."@types/responselike-1.0.0"
       sources."accepts-1.3.8"
       sources."ansi-styles-4.3.0"
@@ -89256,7 +89197,7 @@ in
       })
       sources."@types/long-4.0.2"
       sources."@types/mime-3.0.1"
-      sources."@types/node-20.2.6"
+      sources."@types/node-20.3.0"
       sources."@types/normalize-package-data-2.4.1"
       sources."@types/qs-6.9.7"
       sources."@types/range-parser-1.2.4"
@@ -89365,7 +89306,7 @@ in
       })
       sources."call-bind-1.0.2"
       sources."camelcase-6.3.0"
-      sources."caniuse-lite-1.0.30001498"
+      sources."caniuse-lite-1.0.30001502"
       sources."caw-2.0.1"
       sources."chalk-4.1.2"
       sources."chardet-0.7.0"
@@ -89414,7 +89355,7 @@ in
       sources."cookie-0.5.0"
       sources."cookie-signature-1.0.6"
       sources."copy-descriptor-0.1.1"
-      sources."core-js-compat-3.30.2"
+      sources."core-js-compat-3.31.0"
       sources."core-util-is-1.0.3"
       sources."cors-2.8.5"
       (sources."cross-spawn-6.0.5" // {
@@ -90955,7 +90896,7 @@ in
       sources."balanced-match-1.0.2"
       sources."brace-expansion-2.0.1"
       sources."browserslist-4.21.7"
-      sources."caniuse-lite-1.0.30001498"
+      sources."caniuse-lite-1.0.30001502"
       sources."chalk-2.4.2"
       sources."color-convert-1.9.3"
       sources."color-name-1.1.3"
@@ -91268,7 +91209,7 @@ in
     dependencies = [
       sources."@types/glob-7.2.0"
       sources."@types/minimatch-5.1.2"
-      sources."@types/node-20.2.6"
+      sources."@types/node-20.3.0"
       sources."balanced-match-1.0.2"
       sources."brace-expansion-1.1.11"
       sources."chromium-pickle-js-0.2.0"
@@ -91353,7 +91294,7 @@ in
     };
     dependencies = [
       sources."browserslist-4.21.7"
-      sources."caniuse-lite-1.0.30001498"
+      sources."caniuse-lite-1.0.30001502"
       sources."electron-to-chromium-1.4.427"
       sources."escalade-3.1.1"
       sources."fraction.js-4.2.0"
@@ -91424,7 +91365,7 @@ in
     };
     dependencies = [
       sources."@tootallnate/once-1.1.2"
-      sources."@types/node-20.2.6"
+      sources."@types/node-20.3.0"
       sources."@types/yauzl-2.10.0"
       sources."acorn-8.8.2"
       sources."acorn-walk-8.2.0"
@@ -91434,7 +91375,7 @@ in
       sources."ansi-styles-4.3.0"
       sources."ast-types-0.13.4"
       sources."available-typed-arrays-1.0.5"
-      (sources."aws-sdk-2.1395.0" // {
+      (sources."aws-sdk-2.1396.0" // {
         dependencies = [
           sources."uuid-8.0.0"
         ];
@@ -92098,10 +92039,10 @@ in
   balanceofsatoshis = nodeEnv.buildNodePackage {
     name = "balanceofsatoshis";
     packageName = "balanceofsatoshis";
-    version = "15.8.9";
+    version = "15.8.11";
     src = fetchurl {
-      url = "https://registry.npmjs.org/balanceofsatoshis/-/balanceofsatoshis-15.8.9.tgz";
-      sha512 = "zoDADu0A3N75KvC7uILqWl4gwEzc6rPGWIYGeb3PWvk1+E9mFKyKDODfBzb/BTJYB817UL+pHLEpq/t40JWXXQ==";
+      url = "https://registry.npmjs.org/balanceofsatoshis/-/balanceofsatoshis-15.8.11.tgz";
+      sha512 = "nUOcguZIzIIE0fOi0urLlobQGfrMGOaZ6cb2FPDryi+QZQq09aQhihDmVZ9YEcG2tglT5Rgdng1WVzmgRIcEpA==";
     };
     dependencies = [
       sources."@alexbosworth/blockchain-1.4.0"
@@ -92155,7 +92096,7 @@ in
       sources."@types/express-serve-static-core-4.17.35"
       sources."@types/long-4.0.2"
       sources."@types/mime-1.3.2"
-      sources."@types/node-20.2.6"
+      sources."@types/node-20.3.0"
       sources."@types/qs-6.9.7"
       sources."@types/range-parser-1.2.4"
       sources."@types/request-2.48.8"
@@ -92194,7 +92135,7 @@ in
       sources."bip66-1.1.5"
       sources."bip68-1.0.4"
       sources."bitcoin-ops-1.4.1"
-      sources."bitcoinjs-lib-6.1.2"
+      sources."bitcoinjs-lib-6.1.3"
       (sources."bl-4.1.0" // {
         dependencies = [
           sources."readable-stream-3.6.2"
@@ -92313,6 +92254,7 @@ in
           sources."colorette-2.0.19"
           sources."ln-service-54.10.5"
           sources."ln-sync-4.3.2"
+          sources."tiny-secp256k1-2.2.1"
         ];
       })
       (sources."grammy-1.16.1" // {
@@ -92371,6 +92313,7 @@ in
           sources."bitcoinjs-lib-6.1.0"
           sources."bs58-4.0.1"
           sources."bs58check-2.1.2"
+          sources."tiny-secp256k1-2.2.1"
         ];
       })
       sources."ip-2.0.0"
@@ -92404,6 +92347,7 @@ in
           sources."bs58-4.0.1"
           sources."bs58check-2.1.2"
           sources."cbor-8.1.0"
+          sources."tiny-secp256k1-2.2.1"
         ];
       })
       (sources."ln-accounting-7.0.1" // {
@@ -92417,43 +92361,24 @@ in
           sources."cbor-8.1.0"
           sources."lightning-9.3.0"
           sources."ln-service-56.3.0"
+          sources."tiny-secp256k1-2.2.1"
           sources."type-fest-3.9.0"
         ];
       })
-      (sources."ln-service-56.5.0" // {
+      (sources."ln-service-56.5.1" // {
         dependencies = [
           sources."@grpc/grpc-js-1.8.15"
           sources."@grpc/proto-loader-0.7.7"
           sources."@types/node-20.2.5"
+          sources."bitcoinjs-lib-6.1.2"
           sources."cliui-8.0.1"
-          sources."lightning-9.5.0"
-          sources."tiny-secp256k1-2.2.2"
+          sources."lightning-9.5.1"
           sources."type-fest-3.11.1"
           sources."yargs-17.7.2"
           sources."yargs-parser-21.1.1"
         ];
       })
-      (sources."ln-sync-5.2.1" // {
-        dependencies = [
-          sources."@grpc/grpc-js-1.8.14"
-          sources."@grpc/proto-loader-0.7.7"
-          sources."@types/node-20.2.3"
-          sources."base-x-3.0.9"
-          sources."bitcoinjs-lib-6.1.1"
-          sources."bs58-4.0.1"
-          sources."bs58check-2.1.2"
-          sources."cliui-8.0.1"
-          (sources."lightning-9.4.0" // {
-            dependencies = [
-              sources."bitcoinjs-lib-6.1.0"
-            ];
-          })
-          sources."ln-service-56.4.0"
-          sources."type-fest-3.11.0"
-          sources."yargs-17.7.2"
-          sources."yargs-parser-21.1.1"
-        ];
-      })
+      sources."ln-sync-5.2.2"
       (sources."ln-telegram-4.6.1" // {
         dependencies = [
           sources."@grammyjs/types-2.12.1"
@@ -92492,6 +92417,7 @@ in
             ];
           })
           sources."raw-body-2.5.1"
+          sources."tiny-secp256k1-2.2.1"
           sources."type-fest-3.5.1"
           sources."utf-8-validate-5.0.10"
           sources."ws-8.11.0"
@@ -92570,7 +92496,11 @@ in
       })
       sources."os-shim-0.1.3"
       sources."os-tmpdir-1.0.2"
-      sources."p2tr-1.3.3"
+      (sources."p2tr-1.3.3" // {
+        dependencies = [
+          sources."tiny-secp256k1-2.2.1"
+        ];
+      })
       (sources."paid-services-5.0.4" // {
         dependencies = [
           sources."@grpc/grpc-js-1.8.14"
@@ -92583,6 +92513,7 @@ in
           sources."lightning-9.3.0"
           sources."ln-service-56.3.0"
           sources."ln-sync-5.2.0"
+          sources."tiny-secp256k1-2.2.1"
           sources."type-fest-3.9.0"
         ];
       })
@@ -92605,6 +92536,7 @@ in
           sources."lightning-7.0.3"
           sources."ln-service-54.9.0"
           sources."raw-body-2.5.1"
+          sources."tiny-secp256k1-2.2.1"
           sources."type-fest-3.5.1"
           sources."utf-8-validate-5.0.10"
           sources."ws-8.11.0"
@@ -92691,7 +92623,7 @@ in
       sources."text-hex-1.0.0"
       sources."through-2.3.8"
       sources."tiny-emitter-2.1.0"
-      sources."tiny-secp256k1-2.2.1"
+      sources."tiny-secp256k1-2.2.2"
       sources."tmp-0.0.29"
       sources."toidentifier-1.0.1"
       sources."tr46-0.0.3"
@@ -92759,10 +92691,10 @@ in
   bash-language-server = nodeEnv.buildNodePackage {
     name = "bash-language-server";
     packageName = "bash-language-server";
-    version = "4.9.2";
+    version = "4.10.0";
     src = fetchurl {
-      url = "https://registry.npmjs.org/bash-language-server/-/bash-language-server-4.9.2.tgz";
-      sha512 = "WchUA3WdUbgocLSJddbmECbkfHxp7hNFbFh7rLaPbqVsL9506HZYumlOQq1fcPGss1iTshJtQYyPzNsPV3XZag==";
+      url = "https://registry.npmjs.org/bash-language-server/-/bash-language-server-4.10.0.tgz";
+      sha512 = "MGrf+vbu1HQa2t8BRQQ1RjtryWOOxzumpyuv0QGNpMGHGmHj4lv2iIitNaseo2cuUyQ/cVLZkj6LMnAZl5kByQ==";
     };
     dependencies = [
       sources."@nodelib/fs.scandir-2.1.5"
@@ -93113,6 +93045,7 @@ in
       sources."mkdirp-classic-0.5.3"
       sources."module-deps-6.2.3"
       sources."object-assign-4.1.1"
+      sources."object-inspect-1.12.3"
       sources."once-1.4.0"
       sources."os-browserify-0.3.0"
       sources."pako-1.0.11"
@@ -93131,7 +93064,7 @@ in
         ];
       })
       sources."punycode-1.4.1"
-      sources."querystring-0.2.0"
+      sources."qs-6.11.2"
       sources."querystring-es3-0.2.1"
       sources."randombytes-2.1.0"
       sources."randomfill-1.0.4"
@@ -93149,6 +93082,7 @@ in
       sources."sha.js-2.4.11"
       sources."shasum-object-1.0.0"
       sources."shell-quote-1.8.1"
+      sources."side-channel-1.0.4"
       sources."simple-concat-1.0.1"
       sources."source-map-0.5.7"
       (sources."stream-browserify-3.0.0" // {
@@ -93174,11 +93108,7 @@ in
       sources."typedarray-0.0.6"
       sources."umd-3.0.3"
       sources."undeclared-identifiers-1.1.3"
-      (sources."url-0.11.0" // {
-        dependencies = [
-          sources."punycode-1.3.2"
-        ];
-      })
+      sources."url-0.11.1"
       sources."util-0.12.5"
       sources."util-deprecate-1.0.2"
       sources."vm-browserify-1.1.2"
@@ -93208,7 +93138,7 @@ in
       sources."@socket.io/component-emitter-3.1.0"
       sources."@types/cookie-0.4.1"
       sources."@types/cors-2.8.13"
-      sources."@types/node-20.2.6"
+      sources."@types/node-20.3.0"
       sources."accepts-1.3.8"
       sources."ansi-regex-5.0.1"
       sources."ansi-styles-4.3.0"
@@ -93877,7 +93807,7 @@ in
       sources."@protobufjs/pool-1.1.0"
       sources."@protobufjs/utf8-1.1.0"
       sources."@types/long-4.0.2"
-      sources."@types/node-20.2.6"
+      sources."@types/node-20.3.0"
       sources."addr-to-ip-port-1.5.4"
       sources."airplay-js-0.2.16"
       sources."ajv-6.12.6"
@@ -94350,7 +94280,7 @@ in
       sources."@szmarczak/http-timer-5.0.1"
       sources."@types/http-cache-semantics-4.0.1"
       sources."@types/minimist-1.2.2"
-      sources."@types/node-20.2.6"
+      sources."@types/node-20.3.0"
       sources."@types/normalize-package-data-2.4.1"
       sources."aggregate-error-3.1.0"
       (sources."ansi-align-3.0.1" // {
@@ -94916,10 +94846,10 @@ in
   cdk8s-cli = nodeEnv.buildNodePackage {
     name = "cdk8s-cli";
     packageName = "cdk8s-cli";
-    version = "2.2.56";
+    version = "2.2.57";
     src = fetchurl {
-      url = "https://registry.npmjs.org/cdk8s-cli/-/cdk8s-cli-2.2.56.tgz";
-      sha512 = "PQ+Snl8PiTiOQwf/T0iX6xWe7ol0S8O7/dWORhI5iL0Bh3oZ00K66zeu0mMmJ7l4U3k5HFodzpZa8TafDmVYVg==";
+      url = "https://registry.npmjs.org/cdk8s-cli/-/cdk8s-cli-2.2.57.tgz";
+      sha512 = "GXw6tQBNtE1zDc+0WfVkhyUwr96CFxd1XJXn3m/4mFpgo/Wh64Wz24jQxBT3YNqq9gEJXC5jxJnPGKEhvU2hiw==";
     };
     dependencies = [
       sources."@colors/colors-1.5.0"
@@ -94976,7 +94906,7 @@ in
       sources."camelcase-6.3.0"
       sources."case-1.6.3"
       sources."cdk8s-2.7.77"
-      sources."cdk8s-plus-25-2.8.21"
+      sources."cdk8s-plus-25-2.8.25"
       sources."chalk-4.1.2"
       sources."chardet-0.7.0"
       sources."clean-stack-2.2.0"
@@ -95004,7 +94934,7 @@ in
       sources."combined-stream-1.0.8"
       sources."commonmark-0.30.0"
       sources."concat-map-0.0.1"
-      sources."constructs-10.2.48"
+      sources."constructs-10.2.50"
       sources."date-format-4.0.14"
       sources."debug-4.3.4"
       sources."decamelize-5.0.1"
@@ -95024,7 +94954,7 @@ in
       sources."dotenv-16.1.4"
       (sources."downlevel-dts-0.11.0" // {
         dependencies = [
-          sources."typescript-5.2.0-dev.20230610"
+          sources."typescript-5.2.0-dev.20230612"
         ];
       })
       sources."emoji-regex-8.0.0"
@@ -95113,7 +95043,7 @@ in
           sources."yargs-16.2.0"
         ];
       })
-      (sources."jsii-srcmak-0.1.924" // {
+      (sources."jsii-srcmak-0.1.926" // {
         dependencies = [
           sources."@jsii/check-node-1.82.0"
           sources."cliui-8.0.1"
@@ -95129,7 +95059,7 @@ in
       })
       sources."json-schema-0.4.0"
       sources."json-schema-traverse-1.0.0"
-      sources."json2jsii-0.3.362"
+      sources."json2jsii-0.3.364"
       sources."jsonfile-6.1.0"
       sources."kuler-2.0.0"
       sources."locate-path-5.0.0"
@@ -95332,7 +95262,7 @@ in
           sources."@jridgewell/sourcemap-codec-1.4.14"
         ];
       })
-      sources."@jsii/check-node-1.82.0"
+      sources."@jsii/check-node-1.83.0"
       sources."@jsii/spec-1.83.0"
       sources."@nodelib/fs.scandir-2.1.5"
       sources."@nodelib/fs.stat-2.0.5"
@@ -95364,9 +95294,9 @@ in
           sources."tslib-1.14.1"
         ];
       })
-      sources."@types/node-20.2.6"
+      sources."@types/node-20.3.0"
       sources."@types/prop-types-15.7.5"
-      sources."@types/react-18.2.10"
+      sources."@types/react-18.2.11"
       sources."@types/scheduler-0.16.3"
       sources."@types/yauzl-2.10.0"
       sources."@types/yoga-layout-1.9.2"
@@ -95437,7 +95367,7 @@ in
       sources."commonmark-0.30.0"
       sources."compress-commons-4.1.1"
       sources."concat-map-0.0.1"
-      sources."constructs-10.2.48"
+      sources."constructs-10.2.50"
       sources."convert-to-spaces-1.0.2"
       sources."cookie-0.4.2"
       sources."core-util-is-1.0.3"
@@ -95465,7 +95395,7 @@ in
       sources."detect-port-1.5.1"
       (sources."downlevel-dts-0.11.0" // {
         dependencies = [
-          sources."typescript-5.2.0-dev.20230610"
+          sources."typescript-5.2.0-dev.20230612"
         ];
       })
       sources."emoji-regex-8.0.0"
@@ -95591,10 +95521,13 @@ in
       sources."isexe-2.0.0"
       sources."js-tokens-4.0.0"
       sources."jsesc-2.5.2"
-      sources."jsii-5.1.1"
+      (sources."jsii-5.1.1" // {
+        dependencies = [
+          sources."@jsii/check-node-1.82.0"
+        ];
+      })
       (sources."jsii-pacmak-1.83.0" // {
         dependencies = [
-          sources."@jsii/check-node-1.83.0"
           sources."cliui-7.0.4"
           sources."clone-2.1.2"
           sources."escape-string-regexp-4.0.0"
@@ -95612,7 +95545,6 @@ in
       })
       (sources."jsii-reflect-1.83.0" // {
         dependencies = [
-          sources."@jsii/check-node-1.83.0"
           sources."cliui-7.0.4"
           sources."fs-extra-10.1.0"
           sources."jsonfile-6.1.0"
@@ -95623,8 +95555,8 @@ in
           sources."yargs-parser-20.2.9"
         ];
       })
-      sources."jsii-rosetta-5.1.0"
-      (sources."jsii-srcmak-0.1.924" // {
+      sources."jsii-rosetta-5.1.1"
+      (sources."jsii-srcmak-0.1.926" // {
         dependencies = [
           sources."fs-extra-9.1.0"
           sources."jsonfile-6.1.0"
@@ -96924,7 +96856,7 @@ in
       sources."@nodelib/fs.scandir-2.1.5"
       sources."@nodelib/fs.stat-2.0.5"
       sources."@nodelib/fs.walk-1.2.8"
-      sources."bash-language-server-4.9.2"
+      sources."bash-language-server-4.10.0"
       sources."braces-3.0.2"
       sources."domino-2.1.6"
       sources."encoding-0.1.13"
@@ -97233,7 +97165,7 @@ in
       sources."callsites-3.1.0"
       sources."camelcase-5.3.1"
       sources."camelcase-keys-6.2.2"
-      sources."caniuse-lite-1.0.30001498"
+      sources."caniuse-lite-1.0.30001502"
       (sources."chalk-4.1.2" // {
         dependencies = [
           sources."ansi-styles-4.3.0"
@@ -99297,7 +99229,7 @@ in
       })
       sources."treeverse-3.0.0"
       sources."tslib-1.14.1"
-      (sources."tuf-js-1.1.6" // {
+      (sources."tuf-js-1.1.7" // {
         dependencies = [
           sources."lru-cache-7.18.3"
           sources."make-fetch-happen-11.1.1"
@@ -99517,7 +99449,7 @@ in
       sources."@cycle/run-3.4.0"
       sources."@cycle/time-0.10.1"
       sources."@types/cookiejar-2.1.2"
-      sources."@types/node-20.2.6"
+      sources."@types/node-20.3.0"
       sources."@types/superagent-3.8.2"
       sources."ansi-escapes-3.2.0"
       sources."ansi-regex-2.1.1"
@@ -100887,12 +100819,12 @@ in
           sources."@oclif/core-2.8.5"
         ];
       })
-      (sources."@oclif/plugin-not-found-2.3.24" // {
+      (sources."@oclif/plugin-not-found-2.3.25" // {
         dependencies = [
           sources."@oclif/core-2.8.5"
         ];
       })
-      (sources."@oclif/plugin-update-3.1.17" // {
+      (sources."@oclif/plugin-update-3.1.18" // {
         dependencies = [
           sources."@oclif/core-2.8.5"
           sources."cross-spawn-7.0.3"
@@ -100920,13 +100852,13 @@ in
       sources."@swc/core-win32-ia32-msvc-1.3.62"
       sources."@swc/core-win32-x64-msvc-1.3.62"
       sources."@swc/helpers-0.5.1"
-      sources."@swc/wasm-1.3.62"
+      sources."@swc/wasm-1.3.63"
       sources."@tsconfig/node10-1.0.9"
       sources."@tsconfig/node12-1.0.11"
       sources."@tsconfig/node14-1.0.3"
       sources."@tsconfig/node16-1.0.4"
       sources."@types/cli-progress-3.11.0"
-      sources."@types/node-20.2.6"
+      sources."@types/node-20.3.0"
       sources."acorn-8.8.2"
       sources."acorn-walk-8.2.0"
       sources."ansi-escapes-4.3.2"
@@ -101139,7 +101071,7 @@ in
       sources."@fast-csv/format-4.3.5"
       sources."@fast-csv/parse-4.3.6"
       sources."@search-dump/jsonstream-1.5.0"
-      sources."@types/node-14.18.49"
+      sources."@types/node-14.18.50"
       sources."ajv-6.12.6"
       sources."asn1-0.2.6"
       sources."assert-plus-1.0.0"
@@ -101350,7 +101282,7 @@ in
       sources."@types/cacheable-request-6.0.3"
       sources."@types/http-cache-semantics-4.0.1"
       sources."@types/keyv-3.1.4"
-      sources."@types/node-20.2.6"
+      sources."@types/node-20.3.0"
       sources."@types/responselike-1.0.0"
       sources."@types/yauzl-2.10.0"
       sources."abbrev-1.1.1"
@@ -102418,7 +102350,7 @@ in
       sources."@types/minimist-1.2.2"
       sources."@types/normalize-package-data-2.4.1"
       sources."@types/prop-types-15.7.5"
-      sources."@types/react-18.2.10"
+      sources."@types/react-18.2.11"
       sources."@types/scheduler-0.16.3"
       sources."@types/yoga-layout-1.9.2"
       sources."ajv-6.12.6"
@@ -102443,7 +102375,7 @@ in
       sources."callsites-3.1.0"
       sources."camelcase-5.3.1"
       sources."camelcase-keys-6.2.2"
-      sources."caniuse-lite-1.0.30001498"
+      sources."caniuse-lite-1.0.30001502"
       sources."chalk-2.4.2"
       sources."ci-info-2.0.0"
       sources."cli-boxes-2.2.1"
@@ -103237,7 +103169,7 @@ in
       sources."@types/keyv-3.1.4"
       sources."@types/mime-1.3.2"
       sources."@types/minimatch-5.1.2"
-      sources."@types/node-20.2.6"
+      sources."@types/node-20.3.0"
       sources."@types/qs-6.9.7"
       sources."@types/range-parser-1.2.4"
       sources."@types/responselike-1.0.0"
@@ -103367,7 +103299,7 @@ in
       sources."camel-case-4.1.2"
       sources."camelcase-6.3.0"
       sources."caniuse-api-3.0.0"
-      sources."caniuse-lite-1.0.30001498"
+      sources."caniuse-lite-1.0.30001502"
       (sources."chalk-4.1.2" // {
         dependencies = [
           sources."ansi-styles-4.3.0"
@@ -103443,7 +103375,7 @@ in
           sources."slash-4.0.0"
         ];
       })
-      sources."core-js-compat-3.30.2"
+      sources."core-js-compat-3.31.0"
       sources."core-util-is-1.0.3"
       sources."cross-fetch-3.1.6"
       (sources."cross-spawn-6.0.5" // {
@@ -103523,7 +103455,7 @@ in
       sources."entities-2.2.0"
       sources."env-editor-0.4.2"
       sources."eol-0.9.1"
-      sources."es-module-lexer-1.2.1"
+      sources."es-module-lexer-1.3.0"
       sources."escalade-3.1.1"
       sources."escape-html-1.0.3"
       sources."escape-string-regexp-1.0.5"
@@ -103702,7 +103634,7 @@ in
           sources."commander-8.3.0"
         ];
       })
-      sources."html-webpack-plugin-5.5.2"
+      sources."html-webpack-plugin-5.5.3"
       sources."htmlparser2-6.1.0"
       sources."http-cache-semantics-4.1.1"
       sources."http-deceiver-1.2.7"
@@ -104267,7 +104199,7 @@ in
         ];
       })
       sources."terminal-link-2.1.1"
-      (sources."terser-5.17.7" // {
+      (sources."terser-5.18.0" // {
         dependencies = [
           sources."commander-2.20.3"
           sources."source-map-support-0.5.21"
@@ -104477,10 +104409,10 @@ in
         ];
       })
       sources."@types/minimist-1.2.2"
-      sources."@types/node-20.2.6"
+      sources."@types/node-20.3.0"
       sources."@types/normalize-package-data-2.4.1"
       sources."@types/prop-types-15.7.5"
-      sources."@types/react-18.2.10"
+      sources."@types/react-18.2.11"
       sources."@types/scheduler-0.16.3"
       sources."@types/yauzl-2.10.0"
       sources."@types/yoga-layout-1.9.2"
@@ -104508,7 +104440,7 @@ in
       sources."callsites-3.1.0"
       sources."camelcase-5.3.1"
       sources."camelcase-keys-6.2.2"
-      sources."caniuse-lite-1.0.30001498"
+      sources."caniuse-lite-1.0.30001502"
       sources."chalk-2.4.2"
       sources."chownr-1.1.4"
       sources."ci-info-2.0.0"
@@ -105186,7 +105118,7 @@ in
       sources."@types/markdown-it-12.2.3"
       sources."@types/mdurl-1.0.2"
       sources."@types/minimatch-5.1.2"
-      sources."@types/node-20.2.6"
+      sources."@types/node-20.3.0"
       sources."@types/rimraf-3.0.2"
       sources."@types/triple-beam-1.3.2"
       sources."abbrev-1.1.1"
@@ -106224,7 +106156,7 @@ in
       sources."@types/atob-2.1.2"
       sources."@types/bn.js-5.1.1"
       sources."@types/inquirer-6.5.0"
-      sources."@types/node-20.2.6"
+      sources."@types/node-20.3.0"
       sources."@types/pbkdf2-3.1.0"
       sources."@types/secp256k1-4.0.3"
       sources."@types/through-0.0.30"
@@ -106936,7 +106868,7 @@ in
       sources."@trufflesuite/uws-js-unofficial-20.10.0-unofficial.2"
       sources."@types/bn.js-5.1.1"
       sources."@types/lru-cache-5.1.1"
-      sources."@types/node-20.2.6"
+      sources."@types/node-20.3.0"
       sources."@types/seedrandom-3.0.1"
       sources."abstract-level-1.0.3"
       (sources."abstract-leveldown-7.2.0" // {
@@ -107068,7 +107000,7 @@ in
       sources."@types/common-tags-1.8.1"
       sources."@types/http-cache-semantics-4.0.1"
       sources."@types/keyv-3.1.4"
-      sources."@types/node-20.2.6"
+      sources."@types/node-20.3.0"
       sources."@types/node-fetch-2.6.4"
       sources."@types/responselike-1.0.0"
       sources."@types/yoga-layout-1.9.2"
@@ -107095,7 +107027,7 @@ in
         ];
       })
       sources."camelcase-6.3.0"
-      sources."caniuse-lite-1.0.30001498"
+      sources."caniuse-lite-1.0.30001502"
       (sources."chalk-4.1.2" // {
         dependencies = [
           sources."ansi-styles-4.3.0"
@@ -108090,7 +108022,7 @@ in
       sources."treeverse-1.0.4"
       sources."truncate-utf8-bytes-1.0.2"
       sources."tslib-2.5.3"
-      (sources."tuf-js-1.1.6" // {
+      (sources."tuf-js-1.1.7" // {
         dependencies = [
           sources."make-fetch-happen-11.1.1"
           sources."minipass-fetch-3.0.3"
@@ -108540,15 +108472,15 @@ in
   "@gitbeaker/cli" = nodeEnv.buildNodePackage {
     name = "_at_gitbeaker_slash_cli";
     packageName = "@gitbeaker/cli";
-    version = "39.0.0";
+    version = "39.1.0";
     src = fetchurl {
-      url = "https://registry.npmjs.org/@gitbeaker/cli/-/cli-39.0.0.tgz";
-      sha512 = "YI8jUUCODpsv3UT+sZQrRAk4rMh3dCev6oUK0hWShcFEW1enu52P7HwGSP5oJFZ54ub0zCFsdzQGv002f8uCdA==";
+      url = "https://registry.npmjs.org/@gitbeaker/cli/-/cli-39.1.0.tgz";
+      sha512 = "8TdrE7HwoFFXFmRz+O19BmdV2n1PbZ5jPSc5mzEp7HA7T70VG6r7A/xk2AJYNB9gw7azVJhWq34OzpTpkQy4hQ==";
     };
     dependencies = [
-      sources."@gitbeaker/core-39.0.0"
-      sources."@gitbeaker/requester-utils-39.0.0"
-      sources."@gitbeaker/rest-39.0.0"
+      sources."@gitbeaker/core-39.1.0"
+      sources."@gitbeaker/requester-utils-39.1.0"
+      sources."@gitbeaker/rest-39.1.0"
       sources."ansi-styles-4.3.0"
       sources."call-bind-1.0.2"
       sources."chalk-4.1.2"
@@ -109396,7 +109328,7 @@ in
       sources."@nodelib/fs.walk-1.2.8"
       sources."@sindresorhus/is-0.14.0"
       sources."@szmarczak/http-timer-1.1.2"
-      sources."@types/node-20.2.6"
+      sources."@types/node-20.3.0"
       sources."@types/parse-json-4.0.0"
       sources."@types/websocket-1.0.2"
       sources."abort-controller-3.0.0"
@@ -109910,7 +109842,7 @@ in
       sources."@peculiar/json-schema-1.1.12"
       sources."@peculiar/webcrypto-1.4.3"
       sources."@repeaterjs/repeater-3.0.4"
-      sources."@types/node-20.2.6"
+      sources."@types/node-20.3.0"
       sources."@types/parse-json-4.0.0"
       sources."@types/ws-8.5.5"
       sources."@vue/compiler-core-3.3.4"
@@ -110176,7 +110108,7 @@ in
       sources."@peculiar/webcrypto-1.4.3"
       sources."@repeaterjs/repeater-3.0.4"
       sources."@types/json-schema-7.0.9"
-      sources."@types/node-20.2.6"
+      sources."@types/node-20.3.0"
       sources."@types/ws-8.5.5"
       sources."@whatwg-node/events-0.0.3"
       sources."@whatwg-node/fetch-0.8.8"
@@ -111998,7 +111930,7 @@ in
       sources."@colors/colors-1.5.0"
       sources."@fast-csv/format-4.3.5"
       sources."@fast-csv/parse-4.3.6"
-      sources."@types/node-14.18.49"
+      sources."@types/node-14.18.50"
       sources."ajv-6.12.6"
       sources."ansi-regex-5.0.1"
       sources."ansi-styles-4.3.0"
@@ -112008,7 +111940,7 @@ in
       sources."async-2.6.4"
       sources."asynckit-0.4.0"
       sources."available-typed-arrays-1.0.5"
-      sources."aws-sdk-2.1395.0"
+      sources."aws-sdk-2.1396.0"
       sources."aws-sign2-0.7.0"
       sources."aws4-1.12.0"
       sources."base64-js-1.5.1"
@@ -112710,7 +112642,7 @@ in
       sources."@protobufjs/pool-1.1.0"
       sources."@protobufjs/utf8-1.1.0"
       sources."@selderee/plugin-htmlparser2-0.11.0"
-      sources."@types/node-20.2.6"
+      sources."@types/node-20.3.0"
       (sources."@types/node-fetch-2.6.4" // {
         dependencies = [
           sources."form-data-3.0.1"
@@ -113642,7 +113574,7 @@ in
       })
       sources."@tootallnate/once-2.0.0"
       sources."@types/nanoid-3.0.0"
-      sources."@types/node-20.2.6"
+      sources."@types/node-20.3.0"
       sources."@types/ws-8.5.5"
       sources."abab-2.0.6"
       sources."abbrev-1.1.1"
@@ -116108,7 +116040,7 @@ in
       sources."@socket.io/component-emitter-3.1.0"
       sources."@types/cookie-0.4.1"
       sources."@types/cors-2.8.13"
-      sources."@types/node-20.2.6"
+      sources."@types/node-20.3.0"
       sources."accepts-1.3.8"
       sources."ansi-regex-5.0.1"
       sources."ansi-styles-4.3.0"
@@ -116424,7 +116356,7 @@ in
       sources."bufferutil-4.0.7"
       sources."bytes-3.1.2"
       sources."call-bind-1.0.2"
-      sources."caniuse-lite-1.0.30001498"
+      sources."caniuse-lite-1.0.30001502"
       sources."canvas-2.11.2"
       sources."chalk-2.4.2"
       sources."chardet-1.5.1"
@@ -116445,7 +116377,7 @@ in
       sources."convert-source-map-1.9.0"
       sources."cookie-0.5.0"
       sources."cookie-signature-1.0.6"
-      sources."core-js-3.30.2"
+      sources."core-js-3.31.0"
       sources."core-util-is-1.0.3"
       sources."cors-2.8.5"
       sources."create-hash-1.2.0"
@@ -117561,12 +117493,12 @@ in
       sources."@octokit/plugin-enterprise-rest-6.0.1"
       sources."@octokit/plugin-paginate-rest-6.1.2"
       sources."@octokit/plugin-request-log-1.0.4"
-      sources."@octokit/plugin-rest-endpoint-methods-7.2.0"
+      sources."@octokit/plugin-rest-endpoint-methods-7.2.1"
       sources."@octokit/request-6.2.5"
       sources."@octokit/request-error-3.0.3"
       sources."@octokit/rest-19.0.11"
       sources."@octokit/tsconfig-1.0.2"
-      sources."@octokit/types-9.3.0"
+      sources."@octokit/types-9.3.1"
       sources."@parcel/watcher-2.0.4"
       sources."@pkgjs/parseargs-0.11.0"
       sources."@sigstore/protobuf-specs-0.1.0"
@@ -118270,7 +118202,7 @@ in
       sources."trim-newlines-3.0.1"
       sources."tsconfig-paths-4.2.0"
       sources."tslib-2.5.3"
-      (sources."tuf-js-1.1.6" // {
+      (sources."tuf-js-1.1.7" // {
         dependencies = [
           sources."@npmcli/fs-3.1.0"
           sources."brace-expansion-2.0.1"
@@ -119334,7 +119266,7 @@ in
       sources."@types/commander-2.12.2"
       sources."@types/diff-3.5.5"
       sources."@types/get-stdin-5.0.1"
-      sources."@types/node-20.2.6"
+      sources."@types/node-20.3.0"
       sources."commander-2.20.3"
       sources."diff-3.5.0"
       sources."get-stdin-5.0.1"
@@ -119402,202 +119334,6 @@ in
     bypassCache = true;
     reconstructLock = true;
   };
-  mailwind = nodeEnv.buildNodePackage {
-    name = "mailwind";
-    packageName = "mailwind";
-    version = "2.2.0";
-    src = fetchurl {
-      url = "https://registry.npmjs.org/mailwind/-/mailwind-2.2.0.tgz";
-      sha512 = "DueTDipAb2TVsbDixDZD57E2wE55Uk3i+VsDGF8G46MPeEu5cz2ALdsdgec5PhE2W0Fq0TFl1ihpZuuItdR+bA==";
-    };
-    dependencies = [
-      sources."@alloc/quick-lru-5.2.0"
-      sources."@cspotcode/source-map-support-0.8.1"
-      sources."@jridgewell/gen-mapping-0.3.3"
-      sources."@jridgewell/resolve-uri-3.1.1"
-      sources."@jridgewell/set-array-1.1.2"
-      sources."@jridgewell/sourcemap-codec-1.4.15"
-      sources."@jridgewell/trace-mapping-0.3.9"
-      sources."@nodelib/fs.scandir-2.1.5"
-      sources."@nodelib/fs.stat-2.0.5"
-      sources."@nodelib/fs.walk-1.2.8"
-      sources."@swc/core-1.3.62"
-      sources."@swc/core-darwin-arm64-1.3.62"
-      sources."@swc/core-darwin-x64-1.3.62"
-      sources."@swc/core-linux-arm-gnueabihf-1.3.62"
-      sources."@swc/core-linux-arm64-gnu-1.3.62"
-      sources."@swc/core-linux-arm64-musl-1.3.62"
-      sources."@swc/core-linux-x64-gnu-1.3.62"
-      sources."@swc/core-linux-x64-musl-1.3.62"
-      sources."@swc/core-win32-arm64-msvc-1.3.62"
-      sources."@swc/core-win32-ia32-msvc-1.3.62"
-      sources."@swc/core-win32-x64-msvc-1.3.62"
-      sources."@swc/helpers-0.5.1"
-      sources."@swc/wasm-1.3.62"
-      sources."@tsconfig/node10-1.0.9"
-      sources."@tsconfig/node12-1.0.11"
-      sources."@tsconfig/node14-1.0.3"
-      sources."@tsconfig/node16-1.0.4"
-      sources."@types/node-20.2.6"
-      sources."acorn-8.8.2"
-      sources."acorn-walk-8.2.0"
-      sources."ansi-colors-4.1.3"
-      sources."ansi-regex-5.0.1"
-      sources."ansi-styles-4.3.0"
-      sources."any-promise-1.3.0"
-      sources."anymatch-3.1.3"
-      sources."arg-5.0.2"
-      sources."balanced-match-1.0.2"
-      sources."binary-extensions-2.2.0"
-      sources."boolbase-1.0.0"
-      sources."brace-expansion-1.1.11"
-      sources."braces-3.0.2"
-      sources."camelcase-css-2.0.1"
-      sources."cheerio-1.0.0-rc.10"
-      sources."cheerio-select-1.6.0"
-      (sources."chokidar-3.5.3" // {
-        dependencies = [
-          sources."glob-parent-5.1.2"
-        ];
-      })
-      sources."cliui-8.0.1"
-      sources."color-convert-2.0.1"
-      sources."color-name-1.1.4"
-      sources."commander-6.2.1"
-      sources."concat-map-0.0.1"
-      sources."create-require-1.1.1"
-      sources."css-select-4.3.0"
-      sources."css-what-6.1.0"
-      sources."cssesc-3.0.0"
-      sources."didyoumean-1.2.2"
-      sources."diff-4.0.2"
-      sources."dlv-1.1.3"
-      sources."dom-serializer-1.4.1"
-      sources."domelementtype-2.3.0"
-      sources."domhandler-4.3.1"
-      sources."domutils-2.8.0"
-      sources."emoji-regex-8.0.0"
-      sources."encoding-0.1.13"
-      sources."entities-2.2.0"
-      sources."escalade-3.1.1"
-      sources."escape-goat-3.0.0"
-      (sources."fast-glob-3.2.12" // {
-        dependencies = [
-          sources."glob-parent-5.1.2"
-        ];
-      })
-      sources."fastq-1.15.0"
-      sources."fill-range-7.0.1"
-      sources."fs.realpath-1.0.0"
-      sources."fsevents-2.3.2"
-      sources."function-bind-1.1.1"
-      sources."get-caller-file-2.0.5"
-      sources."glob-7.1.6"
-      sources."glob-parent-6.0.2"
-      sources."has-1.0.3"
-      sources."htmlparser2-6.1.0"
-      sources."iconv-lite-0.6.3"
-      sources."inflight-1.0.6"
-      sources."inherits-2.0.4"
-      sources."is-binary-path-2.1.0"
-      sources."is-core-module-2.12.1"
-      sources."is-extglob-2.1.1"
-      sources."is-fullwidth-code-point-3.0.0"
-      sources."is-glob-4.0.3"
-      sources."is-number-7.0.0"
-      sources."jiti-1.18.2"
-      sources."juice-8.1.0"
-      sources."lilconfig-2.1.0"
-      sources."lines-and-columns-1.2.4"
-      sources."make-error-1.3.6"
-      sources."mensch-0.3.4"
-      sources."merge2-1.4.1"
-      sources."micromatch-4.0.5"
-      sources."mime-2.6.0"
-      sources."minimatch-3.1.2"
-      sources."mz-2.7.0"
-      sources."nanoid-3.3.6"
-      sources."node-fetch-2.6.11"
-      sources."normalize-path-3.0.0"
-      sources."nth-check-2.1.1"
-      sources."object-assign-4.1.1"
-      sources."object-hash-3.0.0"
-      sources."once-1.4.0"
-      sources."parse5-6.0.1"
-      sources."parse5-htmlparser2-tree-adapter-6.0.1"
-      sources."path-is-absolute-1.0.1"
-      sources."path-parse-1.0.7"
-      sources."picocolors-1.0.0"
-      sources."picomatch-2.3.1"
-      sources."pify-2.3.0"
-      sources."pirates-4.0.5"
-      sources."postcss-8.4.24"
-      sources."postcss-import-15.1.0"
-      sources."postcss-js-4.0.1"
-      sources."postcss-load-config-4.0.1"
-      sources."postcss-nested-6.0.1"
-      sources."postcss-selector-parser-6.0.13"
-      sources."postcss-value-parser-4.2.0"
-      sources."queue-microtask-1.2.3"
-      sources."read-cache-1.0.0"
-      sources."readdirp-3.6.0"
-      sources."require-directory-2.1.1"
-      sources."resolve-1.22.3"
-      sources."reusify-1.0.4"
-      sources."run-parallel-1.2.0"
-      sources."safer-buffer-2.1.2"
-      sources."slick-1.12.2"
-      sources."source-map-js-1.0.2"
-      sources."string-width-4.2.3"
-      sources."strip-ansi-6.0.1"
-      (sources."sucrase-3.32.0" // {
-        dependencies = [
-          sources."commander-4.1.1"
-        ];
-      })
-      sources."supports-preserve-symlinks-flag-1.0.0"
-      sources."tailwindcss-3.3.2"
-      sources."thenify-3.3.1"
-      sources."thenify-all-1.6.0"
-      sources."to-regex-range-5.0.1"
-      sources."tr46-0.0.3"
-      sources."ts-interface-checker-0.1.13"
-      (sources."ts-node-10.9.1" // {
-        dependencies = [
-          sources."arg-4.1.3"
-        ];
-      })
-      sources."tslib-2.5.3"
-      sources."typescript-5.1.3"
-      sources."util-deprecate-1.0.2"
-      sources."v8-compile-cache-lib-3.0.1"
-      sources."valid-data-url-3.0.1"
-      (sources."web-resource-inliner-6.0.1" // {
-        dependencies = [
-          sources."domhandler-3.3.0"
-          sources."htmlparser2-5.0.1"
-        ];
-      })
-      sources."webidl-conversions-3.0.1"
-      sources."whatwg-url-5.0.0"
-      sources."wrap-ansi-7.0.0"
-      sources."wrappy-1.0.2"
-      sources."y18n-5.0.8"
-      sources."yaml-2.3.1"
-      sources."yargs-17.6.2"
-      sources."yargs-parser-21.1.1"
-      sources."yn-3.1.1"
-    ];
-    buildInputs = globalBuildInputs;
-    meta = {
-      description = "Use Tailwind CSS to design HTML emails.";
-      homepage = "https://github.com/soheilpro/mailwind";
-      license = "MIT";
-    };
-    production = true;
-    bypassCache = true;
-    reconstructLock = true;
-  };
   markdownlint-cli = nodeEnv.buildNodePackage {
     name = "markdownlint-cli";
     packageName = "markdownlint-cli";
@@ -119686,10 +119422,10 @@ in
   markdownlint-cli2 = nodeEnv.buildNodePackage {
     name = "markdownlint-cli2";
     packageName = "markdownlint-cli2";
-    version = "0.8.0";
+    version = "0.8.1";
     src = fetchurl {
-      url = "https://registry.npmjs.org/markdownlint-cli2/-/markdownlint-cli2-0.8.0.tgz";
-      sha512 = "HCRZPTTM5MS3O1fmZnuK+jAGXDrSmsE8KBcdfdoTHYMq7iGv0IGb5A/rOiQ1lgBuDAVN8cypqrAnMEpCfKak+w==";
+      url = "https://registry.npmjs.org/markdownlint-cli2/-/markdownlint-cli2-0.8.1.tgz";
+      sha512 = "y0Siwt+RApKxSSb0CT9p7z1DcAO+ncjrB9IpC/jflJRIet4namCFmxLTbfBBQdPF6EntPk5yyXKe7vcoPGlnXw==";
     };
     dependencies = [
       sources."@nodelib/fs.scandir-2.1.5"
@@ -119711,7 +119447,7 @@ in
       sources."linkify-it-4.0.1"
       sources."markdown-it-13.0.1"
       sources."markdownlint-0.29.0"
-      sources."markdownlint-cli2-0.8.0"
+      sources."markdownlint-cli2-0.8.1"
       sources."markdownlint-cli2-formatter-default-0.0.4"
       sources."markdownlint-micromark-0.1.5"
       sources."mdurl-1.0.1"
@@ -120073,7 +119809,7 @@ in
       })
       sources."cache-base-1.0.1"
       sources."call-bind-1.0.2"
-      sources."caniuse-lite-1.0.30001498"
+      sources."caniuse-lite-1.0.30001502"
       sources."case-sensitive-paths-webpack-plugin-2.1.2"
       sources."chalk-2.4.2"
       sources."chart.js-2.9.4"
@@ -121596,7 +121332,7 @@ in
       sources."@types/istanbul-lib-coverage-2.0.4"
       sources."@types/istanbul-lib-report-3.0.0"
       sources."@types/istanbul-reports-3.0.1"
-      sources."@types/node-20.2.6"
+      sources."@types/node-20.3.0"
       sources."@types/stack-utils-2.0.1"
       sources."@types/yargs-16.0.5"
       sources."@types/yargs-parser-21.0.0"
@@ -122541,7 +122277,7 @@ in
       sources."@types/cacheable-request-6.0.3"
       sources."@types/http-cache-semantics-4.0.1"
       sources."@types/keyv-3.1.4"
-      sources."@types/node-20.2.6"
+      sources."@types/node-20.3.0"
       sources."@types/responselike-1.0.0"
       sources."abbrev-1.1.1"
       sources."accepts-1.3.8"
@@ -123177,10 +122913,10 @@ in
   np = nodeEnv.buildNodePackage {
     name = "np";
     packageName = "np";
-    version = "8.0.2";
+    version = "8.0.4";
     src = fetchurl {
-      url = "https://registry.npmjs.org/np/-/np-8.0.2.tgz";
-      sha512 = "mkQB4rEx736mbOd8gq4DfTW/Oh11CplO44AalimMehT7EKJB1vht50DdzpsXL78qPbzjPnnP7JddS179dbsAJg==";
+      url = "https://registry.npmjs.org/np/-/np-8.0.4.tgz";
+      sha512 = "a4s1yESHcIwsrk/oaTekfbhb1R/2z2yyfVLX6Atl54w/9+QR01qeYyK3vMWgJ0UY+kYsGzQXausgvUX0pkmIMg==";
     };
     dependencies = [
       sources."@babel/code-frame-7.22.5"
@@ -123219,7 +122955,7 @@ in
       sources."@types/http-cache-semantics-4.0.1"
       sources."@types/keyv-3.1.4"
       sources."@types/minimist-1.2.2"
-      sources."@types/node-20.2.6"
+      sources."@types/node-20.3.0"
       sources."@types/normalize-package-data-2.4.1"
       sources."@types/responselike-1.0.0"
       sources."aggregate-error-4.0.1"
@@ -123621,7 +123357,7 @@ in
           sources."type-fest-3.11.1"
         ];
       })
-      sources."p-timeout-6.1.1"
+      sources."p-timeout-6.1.2"
       sources."p-try-2.2.0"
       (sources."package-json-8.1.0" // {
         dependencies = [
@@ -124267,7 +124003,7 @@ in
         ];
       })
       sources."to-regex-range-5.0.1"
-      (sources."tuf-js-1.1.6" // {
+      (sources."tuf-js-1.1.7" // {
         dependencies = [
           sources."make-fetch-happen-11.1.1"
           sources."minipass-5.0.0"
@@ -124590,7 +124326,7 @@ in
       sources."@types/es-aggregate-error-1.0.2"
       sources."@types/estree-0.0.39"
       sources."@types/json-schema-7.0.12"
-      sources."@types/node-20.2.6"
+      sources."@types/node-20.3.0"
       sources."@types/urijs-1.19.19"
       sources."abort-controller-3.0.0"
       sources."acorn-8.8.2"
@@ -125248,7 +124984,7 @@ in
       sources."caller-path-2.0.0"
       sources."callsites-2.0.0"
       sources."caniuse-api-3.0.0"
-      sources."caniuse-lite-1.0.30001498"
+      sources."caniuse-lite-1.0.30001502"
       sources."caseless-0.12.0"
       sources."chalk-2.4.2"
       sources."chokidar-2.1.8"
@@ -125274,7 +125010,7 @@ in
       sources."convert-source-map-1.9.0"
       sources."copy-descriptor-0.1.1"
       sources."core-js-2.6.12"
-      sources."core-js-compat-3.30.2"
+      sources."core-js-compat-3.31.0"
       sources."core-util-is-1.0.3"
       sources."cosmiconfig-5.2.1"
       (sources."create-ecdh-4.0.4" // {
@@ -125499,7 +125235,7 @@ in
           sources."acorn-8.8.2"
           sources."posthtml-0.15.2"
           sources."posthtml-parser-0.7.2"
-          sources."terser-5.17.7"
+          sources."terser-5.18.0"
         ];
       })
       (sources."htmlparser2-6.1.0" // {
@@ -125793,7 +125529,6 @@ in
       })
       sources."q-1.5.1"
       sources."qs-6.5.3"
-      sources."querystring-0.2.0"
       sources."querystring-es3-0.2.1"
       sources."quote-stream-1.0.2"
       sources."randombytes-2.1.0"
@@ -125985,9 +125720,10 @@ in
       sources."update-browserslist-db-1.0.11"
       sources."uri-js-4.4.1"
       sources."urix-0.1.0"
-      (sources."url-0.11.0" // {
+      (sources."url-0.11.1" // {
         dependencies = [
-          sources."punycode-1.3.2"
+          sources."punycode-1.4.1"
+          sources."qs-6.11.2"
         ];
       })
       sources."use-3.1.1"
@@ -126189,7 +125925,7 @@ in
       sources."buffer-from-1.1.2"
       sources."callsites-3.1.0"
       sources."caniuse-api-3.0.0"
-      sources."caniuse-lite-1.0.30001498"
+      sources."caniuse-lite-1.0.30001502"
       sources."caseless-0.12.0"
       (sources."chalk-4.1.2" // {
         dependencies = [
@@ -126442,7 +126178,7 @@ in
       })
       sources."symbol-tree-3.2.4"
       sources."term-size-2.2.1"
-      (sources."terser-5.17.7" // {
+      (sources."terser-5.18.0" // {
         dependencies = [
           sources."commander-2.20.3"
         ];
@@ -128000,10 +127736,10 @@ in
   pnpm = nodeEnv.buildNodePackage {
     name = "pnpm";
     packageName = "pnpm";
-    version = "8.6.1";
+    version = "8.6.2";
     src = fetchurl {
-      url = "https://registry.npmjs.org/pnpm/-/pnpm-8.6.1.tgz";
-      sha512 = "P54j8gvb96J7h7gEOD8dr9tcs1zcQPzlkK/yIVJVRG/1lYeO5PM0Keag58OIKxrpJlFPb+pqW6deUvh7/CWS5w==";
+      url = "https://registry.npmjs.org/pnpm/-/pnpm-8.6.2.tgz";
+      sha512 = "Dmgwe+T34Xr6UYaTLXSphPS7ok4h2EPkaHQEH6j7USoAk21CzueAdD1nQLkWJwDnZkJucho0LbKntJ+9B5xlUQ==";
     };
     buildInputs = globalBuildInputs;
     meta = {
@@ -128094,12 +127830,12 @@ in
       sources."@swc/core-win32-ia32-msvc-1.3.62"
       sources."@swc/core-win32-x64-msvc-1.3.62"
       sources."@swc/helpers-0.5.1"
-      sources."@swc/wasm-1.3.62"
+      sources."@swc/wasm-1.3.63"
       sources."@tsconfig/node10-1.0.9"
       sources."@tsconfig/node12-1.0.11"
       sources."@tsconfig/node14-1.0.3"
       sources."@tsconfig/node16-1.0.4"
-      sources."@types/node-20.2.6"
+      sources."@types/node-20.3.0"
       sources."acorn-8.8.2"
       sources."acorn-walk-8.2.0"
       sources."ansi-regex-5.0.1"
@@ -128394,7 +128130,7 @@ in
       sources."browserslist-4.21.7"
       sources."caching-transform-4.0.0"
       sources."camelcase-5.3.1"
-      sources."caniuse-lite-1.0.30001498"
+      sources."caniuse-lite-1.0.30001502"
       sources."chalk-2.4.2"
       sources."clean-stack-2.2.0"
       sources."cliui-6.0.0"
@@ -128680,6 +128416,7 @@ in
       sources."buffer-xor-1.0.3"
       sources."builtin-status-codes-3.0.0"
       sources."cached-path-relative-1.1.0"
+      sources."call-bind-1.0.2"
       sources."cipher-base-1.0.4"
       sources."colors-1.4.0"
       sources."combine-source-map-0.8.0"
@@ -128726,6 +128463,7 @@ in
       sources."function-bind-1.1.1"
       sources."gaze-1.1.3"
       sources."get-assigned-identifiers-1.2.0"
+      sources."get-intrinsic-1.2.1"
       (sources."glob-7.2.3" // {
         dependencies = [
           sources."minimatch-3.1.2"
@@ -128738,6 +128476,8 @@ in
       })
       sources."graceful-fs-4.2.11"
       sources."has-1.0.3"
+      sources."has-proto-1.0.1"
+      sources."has-symbols-1.0.3"
       (sources."hash-base-3.1.0" // {
         dependencies = [
           sources."readable-stream-3.6.2"
@@ -128792,6 +128532,7 @@ in
       sources."mute-stream-0.0.8"
       sources."node-static-0.7.11"
       sources."object-assign-4.1.1"
+      sources."object-inspect-1.12.3"
       sources."once-1.4.0"
       (sources."optimist-0.6.1" // {
         dependencies = [
@@ -128816,7 +128557,7 @@ in
         ];
       })
       sources."punycode-1.4.1"
-      sources."querystring-0.2.0"
+      sources."qs-6.11.2"
       sources."querystring-es3-0.2.1"
       sources."randombytes-2.1.0"
       sources."randomfill-1.0.4"
@@ -128838,6 +128579,7 @@ in
       sources."shasum-1.0.2"
       sources."shasum-object-1.0.0"
       sources."shell-quote-1.8.1"
+      sources."side-channel-1.0.4"
       sources."simple-concat-1.0.1"
       sources."sorcery-0.10.0"
       sources."source-map-0.5.7"
@@ -128867,11 +128609,7 @@ in
       sources."typedarray-0.0.6"
       sources."umd-3.0.3"
       sources."undeclared-identifiers-1.1.3"
-      (sources."url-0.11.0" // {
-        dependencies = [
-          sources."punycode-1.3.2"
-        ];
-      })
+      sources."url-0.11.1"
       (sources."util-0.10.4" // {
         dependencies = [
           sources."inherits-2.0.3"
@@ -129176,7 +128914,7 @@ in
       sources."@swc/core-win32-ia32-msvc-1.3.62"
       sources."@swc/core-win32-x64-msvc-1.3.62"
       sources."@swc/helpers-0.5.1"
-      sources."@swc/wasm-1.3.62"
+      sources."@swc/wasm-1.3.63"
       sources."@tsconfig/node10-1.0.9"
       sources."@tsconfig/node12-1.0.11"
       sources."@tsconfig/node14-1.0.3"
@@ -129587,7 +129325,7 @@ in
       sources."@types/glob-7.2.0"
       sources."@types/json-schema-7.0.12"
       sources."@types/minimatch-5.1.2"
-      sources."@types/node-20.2.6"
+      sources."@types/node-20.3.0"
       sources."@types/parse-json-4.0.0"
       sources."@types/prop-types-15.7.5"
       sources."@types/q-1.5.5"
@@ -129723,6 +129461,7 @@ in
           sources."bytes-3.1.2"
           sources."debug-2.6.9"
           sources."ms-2.0.0"
+          sources."qs-6.11.0"
         ];
       })
       (sources."bonjour-3.5.0" // {
@@ -129779,7 +129518,7 @@ in
       sources."camel-case-3.0.0"
       sources."camelcase-5.3.1"
       sources."caniuse-api-3.0.0"
-      sources."caniuse-lite-1.0.30001498"
+      sources."caniuse-lite-1.0.30001502"
       sources."case-sensitive-paths-webpack-plugin-2.4.0"
       sources."caw-2.0.1"
       sources."chalk-2.4.2"
@@ -129856,7 +129595,7 @@ in
       sources."copy-concurrently-1.0.5"
       sources."copy-descriptor-0.1.1"
       sources."core-js-2.6.12"
-      sources."core-js-compat-3.30.2"
+      sources."core-js-compat-3.31.0"
       sources."core-util-is-1.0.3"
       sources."cors-2.8.5"
       sources."cosmiconfig-6.0.0"
@@ -130079,6 +129818,7 @@ in
           sources."debug-2.6.9"
           sources."ms-2.0.0"
           sources."path-to-regexp-0.1.7"
+          sources."qs-6.11.0"
           sources."range-parser-1.2.1"
         ];
       })
@@ -130699,9 +130439,8 @@ in
       sources."pumpify-1.5.1"
       sources."punycode-2.3.0"
       sources."q-1.5.1"
-      sources."qs-6.11.0"
+      sources."qs-6.11.2"
       sources."query-string-5.1.1"
-      sources."querystring-0.2.0"
       sources."querystring-es3-0.2.1"
       sources."querystringify-2.2.0"
       sources."raf-3.4.1"
@@ -131094,9 +130833,9 @@ in
       sources."upper-case-1.1.3"
       sources."uri-js-4.4.1"
       sources."urix-0.1.0"
-      (sources."url-0.11.0" // {
+      (sources."url-0.11.1" // {
         dependencies = [
-          sources."punycode-1.3.2"
+          sources."punycode-1.4.1"
         ];
       })
       (sources."url-loader-2.3.0" // {
@@ -131530,7 +131269,7 @@ in
       sources."@types/eslint-scope-3.7.4"
       sources."@types/estree-1.0.1"
       sources."@types/json-schema-7.0.12"
-      sources."@types/node-14.18.49"
+      sources."@types/node-14.18.50"
       sources."@webassemblyjs/ast-1.11.6"
       sources."@webassemblyjs/floating-point-hex-parser-1.11.6"
       sources."@webassemblyjs/helper-api-error-1.11.6"
@@ -131597,10 +131336,11 @@ in
       sources."buffer-from-1.1.2"
       sources."buffer-xor-1.0.3"
       sources."builtin-status-codes-3.0.0"
+      sources."call-bind-1.0.2"
       sources."call-me-maybe-1.0.2"
       sources."camelcase-6.3.0"
       sources."camelize-1.0.1"
-      sources."caniuse-lite-1.0.30001498"
+      sources."caniuse-lite-1.0.30001502"
       sources."chalk-4.1.2"
       sources."chokidar-3.5.3"
       sources."chrome-trace-event-1.0.3"
@@ -131615,7 +131355,7 @@ in
       sources."commander-2.20.3"
       sources."console-browserify-1.2.0"
       sources."constants-browserify-1.0.0"
-      sources."core-js-3.30.2"
+      sources."core-js-3.31.0"
       sources."core-util-is-1.0.3"
       (sources."create-ecdh-4.0.4" // {
         dependencies = [
@@ -131647,7 +131387,7 @@ in
       sources."emoji-regex-8.0.0"
       sources."encoding-0.1.13"
       sources."enhanced-resolve-5.14.1"
-      sources."es-module-lexer-1.2.1"
+      sources."es-module-lexer-1.3.0"
       sources."es6-promise-3.3.1"
       sources."escalade-3.1.1"
       sources."escape-string-regexp-1.0.5"
@@ -131667,13 +131407,18 @@ in
       sources."fill-range-7.0.1"
       sources."foreach-2.0.6"
       sources."fsevents-2.3.2"
+      sources."function-bind-1.1.1"
       sources."get-caller-file-2.0.5"
+      sources."get-intrinsic-1.2.1"
       sources."glob-parent-5.1.2"
       sources."glob-to-regexp-0.4.1"
       sources."globals-11.12.0"
       sources."graceful-fs-4.2.11"
       sources."handlebars-4.7.7"
+      sources."has-1.0.3"
       sources."has-flag-4.0.0"
+      sources."has-proto-1.0.1"
+      sources."has-symbols-1.0.3"
       (sources."hash-base-3.1.0" // {
         dependencies = [
           sources."inherits-2.0.4"
@@ -131748,6 +131493,7 @@ in
       sources."oas-schema-walker-1.1.5"
       sources."oas-validator-5.0.8"
       sources."object-assign-4.1.1"
+      sources."object-inspect-1.12.3"
       sources."openapi-sampler-1.3.1"
       sources."os-browserify-0.3.0"
       sources."pako-1.0.11"
@@ -131770,7 +131516,7 @@ in
         ];
       })
       sources."punycode-1.4.1"
-      sources."querystring-0.2.0"
+      sources."qs-6.11.2"
       sources."querystring-es3-0.2.1"
       sources."randombytes-2.1.0"
       sources."randomfill-1.0.4"
@@ -131810,6 +131556,7 @@ in
       sources."should-type-1.4.0"
       sources."should-type-adaptors-1.1.0"
       sources."should-util-1.0.1"
+      sources."side-channel-1.0.4"
       sources."slugify-1.4.7"
       sources."source-map-0.6.1"
       sources."source-map-support-0.5.21"
@@ -131829,7 +131576,7 @@ in
       sources."supports-color-7.2.0"
       sources."swagger2openapi-7.0.8"
       sources."tapable-2.2.1"
-      sources."terser-5.17.7"
+      sources."terser-5.18.0"
       sources."terser-webpack-plugin-5.3.9"
       sources."timers-browserify-2.0.12"
       sources."to-arraybuffer-1.0.1"
@@ -131845,11 +131592,7 @@ in
           sources."punycode-2.3.0"
         ];
       })
-      (sources."url-0.11.0" // {
-        dependencies = [
-          sources."punycode-1.3.2"
-        ];
-      })
+      sources."url-0.11.1"
       sources."url-template-2.0.8"
       (sources."util-0.11.1" // {
         dependencies = [
@@ -131893,7 +131636,7 @@ in
     };
     dependencies = [
       sources."@types/prop-types-15.7.5"
-      sources."@types/react-18.2.10"
+      sources."@types/react-18.2.12"
       sources."@types/scheduler-0.16.3"
       sources."@types/yoga-layout-1.9.2"
       sources."ansi-escapes-4.3.2"
@@ -132425,10 +132168,10 @@ in
   rollup = nodeEnv.buildNodePackage {
     name = "rollup";
     packageName = "rollup";
-    version = "3.24.1";
+    version = "3.25.1";
     src = fetchurl {
-      url = "https://registry.npmjs.org/rollup/-/rollup-3.24.1.tgz";
-      sha512 = "REHe5dx30ERBRFS0iENPHy+t6wtSEYkjrhwNsLyh3qpRaZ1+aylvMUdMBUHWUD/RjjLmLzEvY8Z9XRlpcdIkHA==";
+      url = "https://registry.npmjs.org/rollup/-/rollup-3.25.1.tgz";
+      sha512 = "tywOR+rwIt5m2ZAWSe5AIJcTat8vGlnPFAv15ycCrw33t6iFsXZ6mzHVFh2psSjxQPmI+xgzMZZizUAukBI4aQ==";
     };
     dependencies = [
       sources."fsevents-2.3.2"
@@ -132475,15 +132218,15 @@ in
       sources."@types/node-16.11.68"
       sources."@types/semver-7.5.0"
       sources."@types/vscode-1.66.0"
-      sources."@typescript-eslint/eslint-plugin-5.59.9"
-      sources."@typescript-eslint/parser-5.59.9"
-      sources."@typescript-eslint/scope-manager-5.59.9"
-      sources."@typescript-eslint/type-utils-5.59.9"
-      sources."@typescript-eslint/types-5.59.9"
-      sources."@typescript-eslint/typescript-estree-5.59.9"
-      sources."@typescript-eslint/utils-5.59.9"
-      sources."@typescript-eslint/visitor-keys-5.59.9"
-      sources."@vscode/test-electron-2.3.2"
+      sources."@typescript-eslint/eslint-plugin-5.59.11"
+      sources."@typescript-eslint/parser-5.59.11"
+      sources."@typescript-eslint/scope-manager-5.59.11"
+      sources."@typescript-eslint/type-utils-5.59.11"
+      sources."@typescript-eslint/types-5.59.11"
+      sources."@typescript-eslint/typescript-estree-5.59.11"
+      sources."@typescript-eslint/utils-5.59.11"
+      sources."@typescript-eslint/visitor-keys-5.59.11"
+      sources."@vscode/test-electron-2.3.3"
       sources."acorn-8.8.2"
       sources."acorn-jsx-5.3.2"
       sources."agent-base-6.0.2"
@@ -133167,7 +132910,7 @@ in
       sources."@types/http-cache-semantics-4.0.1"
       sources."@types/keyv-3.1.4"
       sources."@types/lodash-4.14.195"
-      sources."@types/node-20.2.6"
+      sources."@types/node-20.3.0"
       sources."@types/responselike-1.0.0"
       sources."adm-zip-0.5.10"
       sources."agent-base-6.0.2"
@@ -133195,7 +132938,7 @@ in
       sources."asynckit-0.4.0"
       sources."at-least-node-1.0.0"
       sources."available-typed-arrays-1.0.5"
-      (sources."aws-sdk-2.1395.0" // {
+      (sources."aws-sdk-2.1396.0" // {
         dependencies = [
           sources."buffer-4.9.2"
           sources."ieee754-1.1.13"
@@ -134309,10 +134052,10 @@ in
   snyk = nodeEnv.buildNodePackage {
     name = "snyk";
     packageName = "snyk";
-    version = "1.1177.0";
+    version = "1.1178.0";
     src = fetchurl {
-      url = "https://registry.npmjs.org/snyk/-/snyk-1.1177.0.tgz";
-      sha512 = "6IMJCEqfJv9E1Ebt7XAAEb+l5F6vqw+jJ5AYX5S9JqtnwH4MiFDZO8DFshvSXtT/ghJq1UEVM9lwxwDhxpdQ/g==";
+      url = "https://registry.npmjs.org/snyk/-/snyk-1.1178.0.tgz";
+      sha512 = "/HrADxpNB5JBkWWneUoRxxJvwwPR42uNKgVI+f83jBPHD3FU68IEeoVS0J3wssKjMX/TxL35FiAikBs2ArZBYg==";
     };
     dependencies = [
       sources."@sentry-internal/tracing-7.54.0"
@@ -134374,7 +134117,7 @@ in
       sources."@socket.io/component-emitter-3.1.0"
       sources."@types/cookie-0.4.1"
       sources."@types/cors-2.8.13"
-      sources."@types/node-20.2.6"
+      sources."@types/node-20.3.0"
       sources."accepts-1.3.8"
       sources."base64id-2.0.0"
       sources."bufferutil-4.0.7"
@@ -135680,7 +135423,7 @@ in
       sources."async-limiter-1.0.1"
       sources."asynckit-0.4.0"
       sources."available-typed-arrays-1.0.5"
-      (sources."aws-sdk-2.1395.0" // {
+      (sources."aws-sdk-2.1396.0" // {
         dependencies = [
           sources."uuid-8.0.0"
         ];
@@ -136894,13 +136637,13 @@ in
       sources."@swc/core-win32-ia32-msvc-1.3.62"
       sources."@swc/core-win32-x64-msvc-1.3.62"
       sources."@swc/helpers-0.5.1"
-      sources."@swc/wasm-1.3.62"
+      sources."@swc/wasm-1.3.63"
       sources."@tsconfig/node10-1.0.9"
       sources."@tsconfig/node12-1.0.11"
       sources."@tsconfig/node14-1.0.3"
       sources."@tsconfig/node16-1.0.4"
       sources."@types/estree-1.0.1"
-      sources."@types/node-20.2.6"
+      sources."@types/node-20.3.0"
       sources."@types/pug-2.0.6"
       sources."acorn-8.8.2"
       sources."acorn-walk-8.2.0"
@@ -136923,7 +136666,7 @@ in
       sources."buffer-crc32-0.2.13"
       sources."call-bind-1.0.2"
       sources."callsites-3.1.0"
-      sources."caniuse-lite-1.0.30001498"
+      sources."caniuse-lite-1.0.30001502"
       sources."chalk-2.4.2"
       sources."character-parser-2.2.0"
       sources."chokidar-3.5.3"
@@ -137201,12 +136944,12 @@ in
       sources."@swc/core-win32-ia32-msvc-1.3.62"
       sources."@swc/core-win32-x64-msvc-1.3.62"
       sources."@swc/helpers-0.5.1"
-      sources."@swc/wasm-1.3.62"
+      sources."@swc/wasm-1.3.63"
       sources."@tsconfig/node10-1.0.9"
       sources."@tsconfig/node12-1.0.11"
       sources."@tsconfig/node14-1.0.3"
       sources."@tsconfig/node16-1.0.4"
-      sources."@types/node-20.2.6"
+      sources."@types/node-20.3.0"
       sources."@types/pug-2.0.6"
       (sources."@vscode/emmet-helper-2.8.4" // {
         dependencies = [
@@ -137230,7 +136973,7 @@ in
       sources."browserslist-4.21.7"
       sources."buffer-crc32-0.2.13"
       sources."call-bind-1.0.2"
-      sources."caniuse-lite-1.0.30001498"
+      sources."caniuse-lite-1.0.30001502"
       sources."chalk-2.4.2"
       sources."character-parser-2.2.0"
       sources."chokidar-3.5.3"
@@ -138157,12 +137900,12 @@ in
       sources."@swc/core-win32-ia32-msvc-1.3.62"
       sources."@swc/core-win32-x64-msvc-1.3.62"
       sources."@swc/helpers-0.5.1"
-      sources."@swc/wasm-1.3.62"
+      sources."@swc/wasm-1.3.63"
       sources."@tsconfig/node10-1.0.9"
       sources."@tsconfig/node12-1.0.11"
       sources."@tsconfig/node14-1.0.3"
       sources."@tsconfig/node16-1.0.4"
-      sources."@types/node-20.2.6"
+      sources."@types/node-20.3.0"
       sources."acorn-8.8.2"
       sources."acorn-walk-8.2.0"
       sources."any-promise-1.3.0"
@@ -138595,10 +138338,10 @@ in
   terser = nodeEnv.buildNodePackage {
     name = "terser";
     packageName = "terser";
-    version = "5.17.7";
+    version = "5.18.0";
     src = fetchurl {
-      url = "https://registry.npmjs.org/terser/-/terser-5.17.7.tgz";
-      sha512 = "/bi0Zm2C6VAexlGgLlVxA0P2lru/sdLyfCVaRMfKVo9nWxbmz7f/sD8VPybPeSUJaJcwmCJis9pBIhcVcG1QcQ==";
+      url = "https://registry.npmjs.org/terser/-/terser-5.18.0.tgz";
+      sha512 = "pdL757Ig5a0I+owA42l6tIuEycRuM7FPY4n62h44mRLRfnOxJkkOHd6i89dOpwZlpF6JXBwaAHF6yWzFrt+QyA==";
     };
     dependencies = [
       sources."@jridgewell/gen-mapping-0.3.3"
@@ -139905,7 +139648,7 @@ in
       sources."@types/cors-2.8.13"
       sources."@types/http-cache-semantics-4.0.1"
       sources."@types/keyv-3.1.4"
-      sources."@types/node-20.2.6"
+      sources."@types/node-20.3.0"
       sources."@types/responselike-1.0.0"
       sources."abbrev-1.1.1"
       sources."abstract-logging-2.0.1"
@@ -139970,7 +139713,7 @@ in
       sources."content-type-1.0.5"
       sources."cookie-0.4.2"
       sources."cookie-signature-1.0.6"
-      sources."core-js-3.30.2"
+      sources."core-js-3.31.0"
       sources."core-util-is-1.0.2"
       sources."cors-2.8.5"
       sources."css-select-4.3.0"
@@ -140398,7 +140141,7 @@ in
       sources."content-type-1.0.5"
       sources."cookie-0.4.0"
       sources."cookie-signature-1.0.6"
-      sources."core-js-3.30.2"
+      sources."core-js-3.31.0"
       sources."core-util-is-1.0.2"
       sources."css-select-1.2.0"
       sources."css-what-2.1.3"
@@ -140993,7 +140736,7 @@ in
       sources."@types/cacheable-request-6.0.3"
       sources."@types/http-cache-semantics-4.0.1"
       sources."@types/keyv-3.1.4"
-      sources."@types/node-20.2.6"
+      sources."@types/node-20.3.0"
       sources."@types/responselike-1.0.0"
       sources."abbrev-1.1.1"
       sources."abstract-logging-2.0.1"
@@ -141074,7 +140817,7 @@ in
       sources."content-type-1.0.5"
       sources."cookie-0.4.0"
       sources."cookie-signature-1.0.6"
-      sources."core-js-3.30.2"
+      sources."core-js-3.31.0"
       sources."core-util-is-1.0.2"
       sources."css-select-1.2.0"
       sources."css-what-2.1.3"
@@ -141461,7 +141204,7 @@ in
       sources."@types/cacheable-request-6.0.3"
       sources."@types/http-cache-semantics-4.0.1"
       sources."@types/keyv-3.1.4"
-      sources."@types/node-20.2.6"
+      sources."@types/node-20.3.0"
       sources."@types/responselike-1.0.0"
       sources."abbrev-1.1.1"
       sources."abstract-logging-2.0.1"
@@ -141542,7 +141285,7 @@ in
       sources."content-type-1.0.5"
       sources."cookie-0.4.0"
       sources."cookie-signature-1.0.6"
-      sources."core-js-3.30.2"
+      sources."core-js-3.31.0"
       sources."core-util-is-1.0.2"
       sources."css-select-1.2.0"
       sources."css-what-2.1.3"
@@ -142360,7 +142103,7 @@ in
       sources."@types/cacheable-request-6.0.3"
       sources."@types/http-cache-semantics-4.0.1"
       sources."@types/keyv-3.1.4"
-      sources."@types/node-20.2.6"
+      sources."@types/node-20.3.0"
       sources."@types/responselike-1.0.0"
       sources."@xmldom/xmldom-0.8.8"
       sources."ajv-6.12.6"
@@ -142575,12 +142318,12 @@ in
       sources."@swc/core-win32-ia32-msvc-1.3.62"
       sources."@swc/core-win32-x64-msvc-1.3.62"
       sources."@swc/helpers-0.5.1"
-      sources."@swc/wasm-1.3.62"
+      sources."@swc/wasm-1.3.63"
       sources."@tsconfig/node10-1.0.9"
       sources."@tsconfig/node12-1.0.11"
       sources."@tsconfig/node14-1.0.3"
       sources."@tsconfig/node16-1.0.4"
-      sources."@types/node-20.2.6"
+      sources."@types/node-20.3.0"
       sources."acorn-8.8.2"
       sources."acorn-walk-8.2.0"
       sources."arg-4.1.3"
@@ -143028,7 +142771,6 @@ in
       })
       sources."punycode-1.4.1"
       sources."qs-6.11.0"
-      sources."querystring-0.2.0"
       sources."querystring-es3-0.2.1"
       sources."quick-lru-5.1.1"
       sources."random-bytes-1.0.0"
@@ -143146,11 +142888,7 @@ in
       sources."umd-3.0.3"
       sources."undeclared-identifiers-1.1.3"
       sources."unpipe-1.0.0"
-      (sources."url-0.11.0" // {
-        dependencies = [
-          sources."punycode-1.3.2"
-        ];
-      })
+      sources."url-0.11.1"
       sources."utf-8-validate-5.0.10"
       sources."util-0.12.5"
       sources."util-deprecate-1.0.2"
@@ -143898,7 +143636,7 @@ in
       sources."@swc/core-win32-ia32-msvc-1.3.62"
       sources."@swc/core-win32-x64-msvc-1.3.62"
       sources."@swc/helpers-0.5.1"
-      sources."@swc/wasm-1.3.62"
+      sources."@swc/wasm-1.3.63"
       sources."@szmarczak/http-timer-4.0.6"
       sources."@tootallnate/once-1.1.2"
       sources."@ts-morph/common-0.11.1"
@@ -144038,7 +143776,7 @@ in
         ];
       })
       sources."call-bind-1.0.2"
-      sources."caniuse-lite-1.0.30001498"
+      sources."caniuse-lite-1.0.30001502"
       (sources."chalk-4.1.2" // {
         dependencies = [
           sources."ansi-styles-4.3.0"
@@ -144086,7 +143824,7 @@ in
       sources."cookie-0.4.2"
       sources."cookie-signature-1.0.6"
       sources."copy-anything-2.0.6"
-      sources."core-js-compat-3.30.2"
+      sources."core-js-compat-3.31.0"
       sources."core-util-is-1.0.3"
       sources."create-require-1.1.1"
       sources."cross-spawn-7.0.3"
@@ -144595,7 +144333,7 @@ in
       sources."restore-cursor-3.1.0"
       sources."reusify-1.0.4"
       sources."rimraf-3.0.2"
-      sources."rollup-3.24.1"
+      sources."rollup-3.25.1"
       sources."run-async-2.4.1"
       sources."run-parallel-1.2.0"
       sources."rxjs-7.8.1"
@@ -144673,7 +144411,7 @@ in
         ];
       })
       sources."tar-stream-2.2.0"
-      sources."terser-5.17.7"
+      sources."terser-5.18.0"
       sources."through-2.3.8"
       (sources."through2-2.0.5" // {
         dependencies = [
@@ -144998,7 +144736,7 @@ in
       sources."typescript-4.9.5"
       sources."uri-js-4.4.1"
       sources."util-deprecate-1.0.2"
-      sources."vue-eslint-parser-9.3.0"
+      sources."vue-eslint-parser-9.3.1"
       sources."which-2.0.2"
       sources."word-wrap-1.2.3"
       sources."wrappy-1.0.2"
@@ -145187,7 +144925,7 @@ in
     };
     dependencies = [
       sources."@vscode/l10n-0.0.13"
-      sources."core-js-3.30.2"
+      sources."core-js-3.31.0"
       sources."jsonc-parser-3.2.0"
       sources."picomatch-2.3.1"
       sources."regenerator-runtime-0.13.11"
@@ -145538,7 +145276,7 @@ in
       sources."@starptech/rehype-webparser-0.10.0"
       sources."@starptech/webparser-0.10.0"
       sources."@szmarczak/http-timer-1.1.2"
-      sources."@types/node-20.2.6"
+      sources."@types/node-20.3.0"
       sources."@types/unist-2.0.6"
       sources."@types/vfile-3.0.2"
       sources."@types/vfile-message-2.0.0"
@@ -146692,7 +146430,7 @@ in
       sources."@szmarczak/http-timer-5.0.1"
       sources."@types/http-cache-semantics-4.0.1"
       sources."@types/minimatch-3.0.5"
-      sources."@types/node-20.2.6"
+      sources."@types/node-20.3.0"
       sources."@types/yauzl-2.10.0"
       sources."abort-controller-3.0.0"
       sources."accepts-1.3.8"
@@ -147356,7 +147094,7 @@ in
       sources."@types/eslint-scope-3.7.4"
       sources."@types/estree-1.0.1"
       sources."@types/json-schema-7.0.12"
-      sources."@types/node-20.2.6"
+      sources."@types/node-20.3.0"
       sources."@webassemblyjs/ast-1.11.6"
       sources."@webassemblyjs/floating-point-hex-parser-1.11.6"
       sources."@webassemblyjs/helper-api-error-1.11.6"
@@ -147380,12 +147118,12 @@ in
       sources."ajv-keywords-3.5.2"
       sources."browserslist-4.21.7"
       sources."buffer-from-1.1.2"
-      sources."caniuse-lite-1.0.30001498"
+      sources."caniuse-lite-1.0.30001502"
       sources."chrome-trace-event-1.0.3"
       sources."commander-2.20.3"
       sources."electron-to-chromium-1.4.427"
       sources."enhanced-resolve-5.14.1"
-      sources."es-module-lexer-1.2.1"
+      sources."es-module-lexer-1.3.0"
       sources."escalade-3.1.1"
       sources."eslint-scope-5.1.1"
       (sources."esrecurse-4.3.0" // {
@@ -147419,7 +147157,7 @@ in
       sources."source-map-support-0.5.21"
       sources."supports-color-8.1.1"
       sources."tapable-2.2.1"
-      sources."terser-5.17.7"
+      sources."terser-5.18.0"
       sources."terser-webpack-plugin-5.3.9"
       sources."update-browserslist-db-1.0.11"
       sources."uri-js-4.4.1"
@@ -147457,7 +147195,7 @@ in
       sources."@types/eslint-scope-3.7.4"
       sources."@types/estree-1.0.1"
       sources."@types/json-schema-7.0.12"
-      sources."@types/node-20.2.6"
+      sources."@types/node-20.3.0"
       sources."@webassemblyjs/ast-1.11.6"
       sources."@webassemblyjs/floating-point-hex-parser-1.11.6"
       sources."@webassemblyjs/helper-api-error-1.11.6"
@@ -147484,7 +147222,7 @@ in
       sources."ajv-keywords-3.5.2"
       sources."browserslist-4.21.7"
       sources."buffer-from-1.1.2"
-      sources."caniuse-lite-1.0.30001498"
+      sources."caniuse-lite-1.0.30001502"
       sources."chrome-trace-event-1.0.3"
       sources."clone-deep-4.0.1"
       sources."colorette-2.0.20"
@@ -147493,7 +147231,7 @@ in
       sources."electron-to-chromium-1.4.427"
       sources."enhanced-resolve-5.14.1"
       sources."envinfo-7.8.1"
-      sources."es-module-lexer-1.2.1"
+      sources."es-module-lexer-1.3.0"
       sources."escalade-3.1.1"
       sources."eslint-scope-5.1.1"
       (sources."esrecurse-4.3.0" // {
@@ -147554,7 +147292,7 @@ in
       sources."supports-color-8.1.1"
       sources."supports-preserve-symlinks-flag-1.0.0"
       sources."tapable-2.2.1"
-      (sources."terser-5.17.7" // {
+      (sources."terser-5.18.0" // {
         dependencies = [
           sources."commander-2.20.3"
         ];
@@ -147608,7 +147346,7 @@ in
       sources."@types/http-proxy-1.17.11"
       sources."@types/json-schema-7.0.12"
       sources."@types/mime-1.3.2"
-      sources."@types/node-20.2.6"
+      sources."@types/node-20.3.0"
       sources."@types/qs-6.9.7"
       sources."@types/range-parser-1.2.4"
       sources."@types/retry-0.12.0"
@@ -147659,7 +147397,7 @@ in
       sources."bufferutil-4.0.7"
       sources."bytes-3.0.0"
       sources."call-bind-1.0.2"
-      sources."caniuse-lite-1.0.30001498"
+      sources."caniuse-lite-1.0.30001502"
       sources."chokidar-3.5.3"
       sources."chrome-trace-event-1.0.3"
       sources."colorette-2.0.20"
@@ -147690,7 +147428,7 @@ in
       sources."electron-to-chromium-1.4.427"
       sources."encodeurl-1.0.2"
       sources."enhanced-resolve-5.14.1"
-      sources."es-module-lexer-1.2.1"
+      sources."es-module-lexer-1.3.0"
       sources."escalade-3.1.1"
       sources."escape-html-1.0.3"
       sources."eslint-scope-5.1.1"
@@ -147867,7 +147605,7 @@ in
       sources."strip-final-newline-2.0.0"
       sources."supports-color-8.1.1"
       sources."tapable-2.2.1"
-      sources."terser-5.17.7"
+      sources."terser-5.18.0"
       (sources."terser-webpack-plugin-5.3.9" // {
         dependencies = [
           sources."ajv-6.12.6"
@@ -147938,7 +147676,7 @@ in
       sources."@types/eslint-scope-3.7.4"
       sources."@types/estree-1.0.1"
       sources."@types/json-schema-7.0.12"
-      sources."@types/node-20.2.6"
+      sources."@types/node-20.3.0"
       sources."@webassemblyjs/ast-1.11.6"
       sources."@webassemblyjs/floating-point-hex-parser-1.11.6"
       sources."@webassemblyjs/helper-api-error-1.11.6"
@@ -147964,13 +147702,13 @@ in
       sources."braces-3.0.2"
       sources."browserslist-4.21.7"
       sources."buffer-from-1.1.2"
-      sources."caniuse-lite-1.0.30001498"
+      sources."caniuse-lite-1.0.30001502"
       sources."chrome-trace-event-1.0.3"
       sources."commander-2.20.3"
       sources."dir-glob-3.0.1"
       sources."electron-to-chromium-1.4.427"
       sources."enhanced-resolve-5.14.1"
-      sources."es-module-lexer-1.2.1"
+      sources."es-module-lexer-1.3.0"
       sources."escalade-3.1.1"
       sources."eslint-scope-5.1.1"
       (sources."esrecurse-4.3.0" // {
@@ -148027,7 +147765,7 @@ in
       sources."source-map-support-0.5.21"
       sources."supports-color-8.1.1"
       sources."tapable-2.2.1"
-      sources."terser-5.17.7"
+      sources."terser-5.18.0"
       (sources."terser-webpack-plugin-5.3.9" // {
         dependencies = [
           sources."ajv-6.12.6"
@@ -148081,7 +147819,7 @@ in
       sources."@protobufjs/pool-1.1.0"
       sources."@protobufjs/utf8-1.1.0"
       sources."@types/long-4.0.2"
-      sources."@types/node-20.2.6"
+      sources."@types/node-20.3.0"
       sources."@webtorrent/http-node-1.3.0"
       sources."addr-to-ip-port-1.5.4"
       sources."airplay-js-0.3.0"
@@ -148388,7 +148126,7 @@ in
       sources."stream-to-blob-2.0.1"
       sources."stream-to-blob-url-3.0.2"
       sources."stream-with-known-length-to-buffer-1.0.4"
-      sources."streamx-2.14.0"
+      sources."streamx-2.14.1"
       sources."string-width-4.2.3"
       sources."string2compact-1.3.2"
       sources."string_decoder-1.1.1"
@@ -149298,7 +149036,7 @@ in
       sources."config-chain-1.1.13"
       sources."configstore-5.0.1"
       sources."console-control-strings-1.1.0"
-      sources."core-js-3.30.2"
+      sources."core-js-3.31.0"
       sources."core-util-is-1.0.3"
       sources."create-error-class-3.0.2"
       sources."cross-spawn-7.0.3"
@@ -150208,14 +149946,14 @@ in
       sources."@serialport/stream-10.5.0"
       sources."@types/http-cache-semantics-4.0.1"
       sources."@types/triple-beam-1.3.2"
-      sources."@zwave-js/cc-10.23.2"
-      sources."@zwave-js/config-10.23.2"
+      sources."@zwave-js/cc-10.23.3"
+      sources."@zwave-js/config-10.23.3"
       sources."@zwave-js/core-10.23.2"
-      sources."@zwave-js/host-10.23.2"
+      sources."@zwave-js/host-10.23.3"
       sources."@zwave-js/nvmedit-10.23.2"
-      sources."@zwave-js/serial-10.23.2"
+      sources."@zwave-js/serial-10.23.3"
       sources."@zwave-js/shared-10.22.3"
-      sources."@zwave-js/testing-10.23.2"
+      sources."@zwave-js/testing-10.23.3"
       sources."agent-base-6.0.2"
       sources."alcalzone-shared-4.0.8"
       sources."ansi-colors-4.1.3"
@@ -150343,7 +150081,7 @@ in
       sources."yallist-4.0.0"
       sources."yargs-17.7.2"
       sources."yargs-parser-21.1.1"
-      sources."zwave-js-10.23.2"
+      sources."zwave-js-10.23.3"
     ];
     buildInputs = globalBuildInputs;
     meta = {
