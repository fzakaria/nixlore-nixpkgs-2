From: "Malo Bourgon" <mbourgon@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nodePackages.@githubnext/github-copilot-cli: remove and alias to `github-copilit-cli`
Date: Sat, 29 Apr 2023 05:55:40 +0000
Message-ID: <228854.patch.b4b15b69cb9a@nixpkgs.nixlore.dev>
In-Reply-To: <228854@nixpkgs.nixlore.dev>
References: <228854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228854/commits/b4b15b69cb9afe1cd6b57c43ab031b49cbfce971
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../node-packages/node-packages.json          |   1 -
 .../node-packages/node-packages.nix           | 529 ------------------
 pkgs/development/node-packages/overrides.nix  |   2 +
 3 files changed, 2 insertions(+), 530 deletions(-)

diff --git a/pkgs/development/node-packages/node-packages.json b/pkgs/development/node-packages/node-packages.json
index 29fe54bb8691..dc283fffc80c 100644
--- a/pkgs/development/node-packages/node-packages.json
+++ b/pkgs/development/node-packages/node-packages.json
@@ -154,7 +154,6 @@
 , "git-ssb"
 , "git-standup"
 , "@gitbeaker/cli"
-, "@githubnext/github-copilot-cli"
 , "gitmoji-cli"
 , "glob"
 , "gramma"
diff --git a/pkgs/development/node-packages/node-packages.nix b/pkgs/development/node-packages/node-packages.nix
index 332becb13a9a..9ddb5e7cefdc 100644
--- a/pkgs/development/node-packages/node-packages.nix
+++ b/pkgs/development/node-packages/node-packages.nix
@@ -1588,15 +1588,6 @@ let
         sha512 = "zqWdVIt+2Z+3wqxEOGzR5hXFZ8MGKK52x4vFLw8n58pR6ZfKRx3EXYTxTaYxYHc/PexPUTyimcTWFJbji9Z6Iw==";
       };
     };
-    "@azure/core-rest-pipeline-1.10.1" = {
-      name = "_at_azure_slash_core-rest-pipeline";
-      packageName = "@azure/core-rest-pipeline";
-      version = "1.10.1";
-      src = fetchurl {
-        url = "https://registry.npmjs.org/@azure/core-rest-pipeline/-/core-rest-pipeline-1.10.1.tgz";
-        sha512 = "Kji9k6TOFRDB5ZMTw8qUf2IJ+CeJtsuMdAHox9eqpTf1cefiNMpzrfnF6sINEBZJsaVaWgQ0o48B6kcUH68niA==";
-      };
-    };
     "@azure/core-rest-pipeline-1.10.3" = {
       name = "_at_azure_slash_core-rest-pipeline";
       packageName = "@azure/core-rest-pipeline";
@@ -1624,15 +1615,6 @@ let
         sha512 = "I5CGMoLtX+pI17ZdiFJZgxMJApsK6jjfm85hpgp3oazCdq5Wxgh4wMr7ge/TTWW1B5WBuvIOI1fMU/FrOAMKrw==";
       };
     };
-    "@azure/core-util-1.2.0" = {
-      name = "_at_azure_slash_core-util";
-      packageName = "@azure/core-util";
-      version = "1.2.0";
-      src = fetchurl {
-        url = "https://registry.npmjs.org/@azure/core-util/-/core-util-1.2.0.tgz";
-        sha512 = "ffGIw+Qs8bNKNLxz5UPkz4/VBM/EZY07mPve1ZYFqYUdPwFqRj0RPk0U7LZMOfT7GCck9YjuT1Rfp1PApNl1ng==";
-      };
-    };
     "@azure/core-util-1.3.1" = {
       name = "_at_azure_slash_core-util";
       packageName = "@azure/core-util";
@@ -1705,15 +1687,6 @@ let
         sha512 = "1lC80yV+Y/gHqkYJ21Qy1Ej/cI/Kt1JcdY0xiM7/+mcEuBAkArR9B1YMY538PMZ5GfyVlYkCHYh/N0CBD5FJlQ==";
       };
     };
-    "@azure/opentelemetry-instrumentation-azure-sdk-1.0.0-beta.3" = {
-      name = "_at_azure_slash_opentelemetry-instrumentation-azure-sdk";
-      packageName = "@azure/opentelemetry-instrumentation-azure-sdk";
-      version = "1.0.0-beta.3";
-      src = fetchurl {
-        url = "https://registry.npmjs.org/@azure/opentelemetry-instrumentation-azure-sdk/-/opentelemetry-instrumentation-azure-sdk-1.0.0-beta.3.tgz";
-        sha512 = "9dvTQQ9OhjX0uh4PtDEMPGTP3WihTVLi+DHL9jRMQMPf0trYEbb8ZRIQNo+1JqchkR1YkBDBkki5hJstpUprtA==";
-      };
-    };
     "@azure/storage-blob-12.11.0" = {
       name = "_at_azure_slash_storage-blob";
       packageName = "@azure/storage-blob";
@@ -9832,15 +9805,6 @@ let
         sha512 = "4DWYNb3dLs2mSCGl65jY3aEgbvPWSHVQV/dmDWiYeWUrMakZQFcymqZOSUNZO0uDrEJoxMu8O5tZktX6UKFwag==";
       };
     };
-    "@opentelemetry/instrumentation-0.35.1" = {
-      name = "_at_opentelemetry_slash_instrumentation";
-      packageName = "@opentelemetry/instrumentation";
-      version = "0.35.1";
-      src = fetchurl {
-        url = "https://registry.npmjs.org/@opentelemetry/instrumentation/-/instrumentation-0.35.1.tgz";
-        sha512 = "EZsvXqxenbRTSNsft6LDcrT4pjAiyZOx3rkDNeqKpwZZe6GmZtsXaZZKuDkJtz9fTjOGjDHjZj9/h80Ya9iIJw==";
-      };
-    };
     "@opentelemetry/resources-1.12.0" = {
       name = "_at_opentelemetry_slash_resources";
       packageName = "@opentelemetry/resources";
@@ -17878,15 +17842,6 @@ let
         sha512 = "ZzXXpZpDRGcy6Pp5V319nDF9/+Ey7jNknEXZyaBajtC5onN0dcBem6ng5jcb3MPH2AjYWRI8XgyNEuzP/6Y5/A==";
       };
     };
-    "applicationinsights-2.6.0" = {
-      name = "applicationinsights";
-      packageName = "applicationinsights";
-      version = "2.6.0";
-      src = fetchurl {
-        url = "https://registry.npmjs.org/applicationinsights/-/applicationinsights-2.6.0.tgz";
-        sha512 = "ldeFvbocbRoMxS361lOwmLL3ltWfgNxALrttge6BrpsPMTStGzevoiqaWieIjZ/3qNmljOd+xmwaNPpBoefdmA==";
-      };
-    };
     "applicationinsights-native-metrics-0.0.9" = {
       name = "applicationinsights-native-metrics";
       packageName = "applicationinsights-native-metrics";
@@ -21622,15 +21577,6 @@ let
         sha512 = "OfZpABRQQf+Xsmju8XE9bDjs+uU4vLREGolP7bDgcpsI17QREyZ4Bl+2KLxxx1kCgA0fAIhKQBaBYh+PEcCqYQ==";
       };
     };
-    "broadcast-channel-3.7.0" = {
-      name = "broadcast-channel";
-      packageName = "broadcast-channel";
-      version = "3.7.0";
-      src = fetchurl {
-        url = "https://registry.npmjs.org/broadcast-channel/-/broadcast-channel-3.7.0.tgz";
-        sha512 = "cIAKJXAxGJceNZGTZSBzMxzyOn72cVgPnKx4dc6LRjQgbaJUQqhy5rzL3zbMxkMWsGKkv2hSFkPRMEXfoMZ2Mg==";
-      };
-    };
     "broadcast-stream-0.2.2" = {
       name = "broadcast-stream";
       packageName = "broadcast-stream";
@@ -30372,15 +30318,6 @@ let
         sha512 = "dJwUS0915pkjjimPJVDnS/QQHsH0aOYhnZsLJdnZIMOrB+csj8RnZhWTuwnm8R5v3Z7OZs+ksv5luC14DGB7eg==";
       };
     };
-    "diagnostic-channel-publishers-1.0.6" = {
-      name = "diagnostic-channel-publishers";
-      packageName = "diagnostic-channel-publishers";
-      version = "1.0.6";
-      src = fetchurl {
-        url = "https://registry.npmjs.org/diagnostic-channel-publishers/-/diagnostic-channel-publishers-1.0.6.tgz";
-        sha512 = "RE5AP4JmEm/CV06gOyFdgWWm3gMNOoXulod2mq4ysiz9s77ZhHb1P1DGrfePHjNOmgvWglhegmj5q8DNtjRrEg==";
-      };
-    };
     "dicer-0.2.5" = {
       name = "dicer";
       packageName = "dicer";
@@ -42238,15 +42175,6 @@ let
         sha512 = "PmYgFfkTJYAxK+8pkvDghOTTLY5rAa58s7aLCd5lsiWBWxEil2f5VCjWP1I/7uLmgZDver/wXmVzF4sJhZvSIw==";
       };
     };
-    "ink-divider-3.0.0" = {
-      name = "ink-divider";
-      packageName = "ink-divider";
-      version = "3.0.0";
-      src = fetchurl {
-        url = "https://registry.npmjs.org/ink-divider/-/ink-divider-3.0.0.tgz";
-        sha512 = "Mqb9WArtEZCtXw622aHhJqPK157QNc+8ssl9/RvAZlS6nZRCKyW4mYOYCudQh6dSuFGt9eG5yaqT1mJaGmwu+w==";
-      };
-    };
     "ink-select-input-4.2.2" = {
       name = "ink-select-input";
       packageName = "ink-select-input";
@@ -51420,15 +51348,6 @@ let
         sha512 = "Qlox3wRM/Q4Ww9rv1cBmYKNJwWVX/WC+eA3+1S3Fv4EOhrqyp812ZEfVFKQk0AP6RfzmPUUOwEZBbJ8IRt8SOw==";
       };
     };
-    "match-sorter-6.3.1" = {
-      name = "match-sorter";
-      packageName = "match-sorter";
-      version = "6.3.1";
-      src = fetchurl {
-        url = "https://registry.npmjs.org/match-sorter/-/match-sorter-6.3.1.tgz";
-        sha512 = "mxybbo3pPNuA+ZuCUhm5bwNkXrJTbsk5VWbR5wiwz/GC6LIiegBGn2w3O08UG/jdbYLinw51fSQ5xNU1U3MgBw==";
-      };
-    };
     "matchdep-2.0.0" = {
       name = "matchdep";
       packageName = "matchdep";
@@ -52896,15 +52815,6 @@ let
         sha512 = "+CQ76pabE9egniSEdmDuH+j2cYyIBKP97kujG8ZLZyLCRq5ExwtIy4DPHPFrq4jVbhMRBnyjuH50KU9Ohs8QCg==";
       };
     };
-    "microseconds-0.2.0" = {
-      name = "microseconds";
-      packageName = "microseconds";
-      version = "0.2.0";
-      src = fetchurl {
-        url = "https://registry.npmjs.org/microseconds/-/microseconds-0.2.0.tgz";
-        sha512 = "n7DHHMjR1avBbSpsTBj6fmMGh2AGrifVV4e+WYc3Q9lO+xnSZ3NyhcBND3vzzatt05LFhoKFRxrIyklmLlUtyA==";
-      };
-    };
     "middleware-handler-0.2.0" = {
       name = "middleware-handler";
       packageName = "middleware-handler";
@@ -54696,15 +54606,6 @@ let
         sha512 = "Ym8Mn5u8D8Fwo7fHWhD7xEyKe/y/J8Epkxp6iJfZhtgnRva+GN+dQddiWGE2cksWCV92K/HzdHlJWo7aZJDlFw==";
       };
     };
-    "nano-time-1.0.0" = {
-      name = "nano-time";
-      packageName = "nano-time";
-      version = "1.0.0";
-      src = fetchurl {
-        url = "https://registry.npmjs.org/nano-time/-/nano-time-1.0.0.tgz";
-        sha512 = "flnngywOoQ0lLQOTRNexn2gGSNuM9bKj9RZAWSzhQ+UJYaAFG9bac4DW9VHjUAzrOaIcajHybCTHe/bkvozQqA==";
-      };
-    };
     "nanoassert-1.1.0" = {
       name = "nanoassert";
       packageName = "nanoassert";
@@ -57515,15 +57416,6 @@ let
         sha512 = "lgHwxlxV1qIg1Eap7LgIeoBWIMFibOjbrYPIPJZcI1mmGAI2m3lNYpK12Y+GBdPQ0U1hRwSord7GIaawz962qQ==";
       };
     };
-    "oblivious-set-1.0.0" = {
-      name = "oblivious-set";
-      packageName = "oblivious-set";
-      version = "1.0.0";
-      src = fetchurl {
-        url = "https://registry.npmjs.org/oblivious-set/-/oblivious-set-1.0.0.tgz";
-        sha512 = "z+pI07qxo4c2CulUHCDf9lcqDlMSo72N/4rLUpRXf6fu+q8vjt8y0xS+Tlf8NTJDdTXHbdeO1n3MlbctwEoXZw==";
-      };
-    };
     "observ-0.2.0" = {
       name = "observ";
       packageName = "observ";
@@ -65246,15 +65138,6 @@ let
         sha512 = "kKr2uQ2AokadPjvTyKJQad9xELbZwYzWlNfI3Uz2j/ib5u6H9lDP7fUUR//rMycd0gv4Z5P1qXMfXR8YpIxrjQ==";
       };
     };
-    "radash-9.5.0" = {
-      name = "radash";
-      packageName = "radash";
-      version = "9.5.0";
-      src = fetchurl {
-        url = "https://registry.npmjs.org/radash/-/radash-9.5.0.tgz";
-        sha512 = "t0s8BJlvrk8YPaOS8X0J2xzqAsBlXAUkDEjoBXwlzaXsXNCpBILjT9OvWlabLa2KB/r4XrhThdXjxMs7SiCyIw==";
-      };
-    };
     "raf-3.3.2" = {
       name = "raf";
       packageName = "raf";
@@ -65777,15 +65660,6 @@ let
         sha512 = "fBASbA6LnOU9dOU2eW7aQ8xmYBSXUIWr+UmF9b1efZBazGNO+rcXT/icdKnYm2pTwcRylVUYwW7H1PHfLekVzA==";
       };
     };
-    "react-query-3.39.3" = {
-      name = "react-query";
-      packageName = "react-query";
-      version = "3.39.3";
-      src = fetchurl {
-        url = "https://registry.npmjs.org/react-query/-/react-query-3.39.3.tgz";
-        sha512 = "nLfLz7GiohKTJDuT4us4X3h/8unOh+00MLb2yJoGTPjxKs2bc1iDhkNx2bd5MKklXnOD3NrVZ+J2UXujA5In4g==";
-      };
-    };
     "react-reconciler-0.24.0" = {
       name = "react-reconciler";
       packageName = "react-reconciler";
@@ -67631,15 +67505,6 @@ let
         sha512 = "C9hAO4eoEsX+OXA4rla66pXZQ+TLQ8T9dttgQj18yuKlPMTVkIkdYXvlMC55IuUsIkV6DpmQYi10JKFLaU+l7w==";
       };
     };
-    "remove-accents-0.4.2" = {
-      name = "remove-accents";
-      packageName = "remove-accents";
-      version = "0.4.2";
-      src = fetchurl {
-        url = "https://registry.npmjs.org/remove-accents/-/remove-accents-0.4.2.tgz";
-        sha512 = "7pXIJqJOq5tFgG1A2Zxti3Ht8jJF337m4sowbuHsW30ZnkQFnDzy9qBNhgzX8ZLW4+UBcXiiR7SwR6pokHsxiA==";
-      };
-    };
     "remove-array-items-1.1.1" = {
       name = "remove-array-items";
       packageName = "remove-array-items";
@@ -76444,15 +76309,6 @@ let
         sha512 = "pkY1fj1cKHb2seWDy0B16HeWyczlJA9/WW3u3c4z/NiWDsO3DOU5D7nhTLE9CF0yXv/QZFY7sEJmj24dK+Rrqw==";
       };
     };
-    "tiny-invariant-1.3.1" = {
-      name = "tiny-invariant";
-      packageName = "tiny-invariant";
-      version = "1.3.1";
-      src = fetchurl {
-        url = "https://registry.npmjs.org/tiny-invariant/-/tiny-invariant-1.3.1.tgz";
-        sha512 = "AD5ih2NlSssTCwsMznbvwMZpJ1cbhkGd2uueNxzv2jDlEeZdU04JQfRnggJQ8DrcVBGjAsCKwFBbDlVNtEMlzw==";
-      };
-    };
     "tiny-queue-0.2.1" = {
       name = "tiny-queue";
       packageName = "tiny-queue";
@@ -77362,15 +77218,6 @@ let
         sha512 = "c3zayb8/kWWpycWYg87P71E1S1ZL6b6IJxfb5fvsUgsf0S2MVGaDhDXXjDMpdCpfWXqptc+4mXwmiy1ypXqRAA==";
       };
     };
-    "ts-dedent-2.2.0" = {
-      name = "ts-dedent";
-      packageName = "ts-dedent";
-      version = "2.2.0";
-      src = fetchurl {
-        url = "https://registry.npmjs.org/ts-dedent/-/ts-dedent-2.2.0.tgz";
-        sha512 = "q5W7tVM71e2xjHZTlgfTDoPF/SmqKG5hddq9SzR49CH2hayqRKJtQ4mtRlSxKaJlR/+9rEM+mnBHf7I2/BQcpQ==";
-      };
-    };
     "ts-error-1.0.6" = {
       name = "ts-error";
       packageName = "ts-error";
@@ -79531,15 +79378,6 @@ let
         sha512 = "6bc58dPYhCMHHuwxldQxO3RRNZ4eCogZ/st++0+fcC1nr0jiGUtAdBJ2qzmLQWSxbtz42pWt4QQMiZ9HvZf5cg==";
       };
     };
-    "unload-2.2.0" = {
-      name = "unload";
-      packageName = "unload";
-      version = "2.2.0";
-      src = fetchurl {
-        url = "https://registry.npmjs.org/unload/-/unload-2.2.0.tgz";
-        sha512 = "B60uB5TNBLtN6/LsgAf3udH9saB5p7gqJwcFfbOEZ8BcBHnGwCf6G/TGiEqkRAxX7zAFIUtzdrXQSdL3Q/wqNA==";
-      };
-    };
     "unordered-array-remove-1.0.2" = {
       name = "unordered-array-remove";
       packageName = "unordered-array-remove";
@@ -80071,24 +79909,6 @@ let
         sha512 = "cwESVXlO3url9YWlFW/TA9cshCEhtu7IKJ/p5soJ/gGpj7vbvFrAY/eIioQ6Dw23KjZhYgiIo8HOs1nQ2vr/oQ==";
       };
     };
-    "use-sync-external-store-1.2.0" = {
-      name = "use-sync-external-store";
-      packageName = "use-sync-external-store";
-      version = "1.2.0";
-      src = fetchurl {
-        url = "https://registry.npmjs.org/use-sync-external-store/-/use-sync-external-store-1.2.0.tgz";
-        sha512 = "eEgnFxGQ1Ife9bzYs6VLi8/4X6CObHMw9Qr9tPY43iKwsPw8xE8+EFsf/2cFZ5S3esXgpWgtSCtLNS41F+sKPA==";
-      };
-    };
-    "use-zustand-0.0.1" = {
-      name = "use-zustand";
-      packageName = "use-zustand";
-      version = "0.0.1";
-      src = fetchurl {
-        url = "https://registry.npmjs.org/use-zustand/-/use-zustand-0.0.1.tgz";
-        sha512 = "axjswesUfXirTQ1CC1F4r0dkaI7g2nMEftyvg23Wq4PnAbLogswzj+o5gbnnnQaQOMXKHxNZIlYpKfuTnL466Q==";
-      };
-    };
     "user-home-2.0.0" = {
       name = "user-home";
       packageName = "user-home";
@@ -85265,15 +85085,6 @@ let
         sha512 = "m46AKbrzKVzOzs/DZgVnG5H55N1sv1M8qZU3A8RIKbs3mrACDNeIOeilDymVb2HdmP8uwshOCF4uJ8uM9rCqJw==";
       };
     };
-    "zustand-4.3.7" = {
-      name = "zustand";
-      packageName = "zustand";
-      version = "4.3.7";
-      src = fetchurl {
-        url = "https://registry.npmjs.org/zustand/-/zustand-4.3.7.tgz";
-        sha512 = "dY8ERwB9Nd21ellgkBZFhudER8KVlelZm8388B5nDAXhO/+FZDhYMuRnqDgu5SYyRgz/iaf8RKnbUs/cHfOGlQ==";
-      };
-    };
     "zwave-js-10.16.0" = {
       name = "zwave-js";
       packageName = "zwave-js";
@@ -115465,346 +115276,6 @@ in
     bypassCache = true;
     reconstructLock = true;
   };
-  "@githubnext/github-copilot-cli" = nodeEnv.buildNodePackage {
-    name = "_at_githubnext_slash_github-copilot-cli";
-    packageName = "@githubnext/github-copilot-cli";
-    version = "0.1.33";
-    src = fetchurl {
-      url = "https://registry.npmjs.org/@githubnext/github-copilot-cli/-/github-copilot-cli-0.1.33.tgz";
-      sha512 = "/UU2qQ/k9bPzf1aN3zJallDT6JwfQIgBX6O5z62SfyGpPZaDrgNoYF7M2G2MIKnYb+hlyosiWZ/nrmOG8XRwsg==";
-    };
-    dependencies = [
-      sources."@azure/abort-controller-1.1.0"
-      sources."@azure/core-auth-1.4.0"
-      (sources."@azure/core-rest-pipeline-1.10.1" // {
-        dependencies = [
-          sources."uuid-8.3.2"
-        ];
-      })
-      sources."@azure/core-tracing-1.0.1"
-      sources."@azure/core-util-1.2.0"
-      sources."@azure/logger-1.0.4"
-      sources."@azure/opentelemetry-instrumentation-azure-sdk-1.0.0-beta.3"
-      sources."@babel/runtime-7.21.5"
-      sources."@colors/colors-1.5.0"
-      sources."@mapbox/node-pre-gyp-1.0.10"
-      sources."@microsoft/applicationinsights-web-snippet-1.0.1"
-      sources."@opentelemetry/api-1.4.1"
-      sources."@opentelemetry/core-1.12.0"
-      sources."@opentelemetry/instrumentation-0.35.1"
-      sources."@opentelemetry/resources-1.12.0"
-      sources."@opentelemetry/sdk-trace-base-1.12.0"
-      sources."@opentelemetry/semantic-conventions-1.12.0"
-      sources."@tootallnate/once-2.0.0"
-      sources."@types/prop-types-15.7.5"
-      sources."@types/react-18.2.0"
-      sources."@types/scheduler-0.16.3"
-      sources."@types/yoga-layout-1.9.2"
-      sources."abbrev-1.1.1"
-      sources."agent-base-6.0.2"
-      (sources."ansi-escapes-4.3.2" // {
-        dependencies = [
-          sources."type-fest-0.21.3"
-        ];
-      })
-      sources."ansi-regex-5.0.1"
-      sources."ansi-styles-4.3.0"
-      sources."ansicolors-0.3.2"
-      sources."any-promise-1.3.0"
-      sources."applicationinsights-2.6.0"
-      sources."applicationinsights-native-metrics-0.0.9"
-      sources."aproba-2.0.0"
-      sources."are-we-there-yet-2.0.0"
-      sources."arr-rotate-1.0.0"
-      sources."astral-regex-2.0.0"
-      sources."async-hook-jl-1.7.6"
-      (sources."async-listener-0.6.10" // {
-        dependencies = [
-          sources."semver-5.7.1"
-        ];
-      })
-      sources."asynckit-0.4.0"
-      sources."auto-bind-4.0.0"
-      sources."axios-1.4.0"
-      sources."balanced-match-1.0.2"
-      sources."base64-js-1.5.1"
-      sources."big-integer-1.6.51"
-      sources."bl-5.1.0"
-      sources."brace-expansion-1.1.11"
-      sources."broadcast-channel-3.7.0"
-      sources."buffer-6.0.3"
-      sources."bufferutil-4.0.7"
-      sources."cardinal-2.1.1"
-      sources."chalk-5.2.0"
-      sources."chardet-0.7.0"
-      sources."chownr-2.0.0"
-      sources."ci-info-2.0.0"
-      sources."cli-boxes-2.2.1"
-      sources."cli-cursor-3.1.0"
-      (sources."cli-highlight-2.1.11" // {
-        dependencies = [
-          sources."chalk-4.1.2"
-        ];
-      })
-      sources."cli-spinners-2.8.0"
-      sources."cli-table3-0.6.3"
-      sources."cli-truncate-2.1.0"
-      sources."cli-width-4.0.0"
-      sources."cliui-7.0.4"
-      sources."clone-1.0.4"
-      (sources."cls-hooked-4.2.2" // {
-        dependencies = [
-          sources."semver-5.7.1"
-        ];
-      })
-      sources."code-excerpt-3.0.0"
-      sources."color-convert-2.0.1"
-      sources."color-name-1.1.4"
-      sources."color-support-1.1.3"
-      sources."combined-stream-1.0.8"
-      sources."commander-9.5.0"
-      sources."concat-map-0.0.1"
-      sources."console-control-strings-1.1.0"
-      sources."continuation-local-storage-3.2.1"
-      sources."convert-to-spaces-1.0.2"
-      sources."csstype-3.1.2"
-      sources."debug-4.3.4"
-      sources."defaults-1.0.4"
-      sources."delayed-stream-1.0.0"
-      sources."delegates-1.0.0"
-      sources."detect-libc-2.0.1"
-      sources."detect-node-2.1.0"
-      (sources."diagnostic-channel-1.1.0" // {
-        dependencies = [
-          sources."semver-5.7.1"
-        ];
-      })
-      sources."diagnostic-channel-publishers-1.0.6"
-      sources."eastasianwidth-0.2.0"
-      sources."emitter-listener-1.1.2"
-      sources."emoji-regex-8.0.0"
-      sources."encoding-0.1.13"
-      sources."escalade-3.1.1"
-      sources."escape-string-regexp-2.0.0"
-      sources."esprima-4.0.1"
-      (sources."external-editor-3.1.0" // {
-        dependencies = [
-          sources."iconv-lite-0.4.24"
-        ];
-      })
-      (sources."figures-3.2.0" // {
-        dependencies = [
-          sources."escape-string-regexp-1.0.5"
-        ];
-      })
-      sources."follow-redirects-1.15.2"
-      sources."form-data-4.0.0"
-      (sources."fs-minipass-2.1.0" // {
-        dependencies = [
-          sources."minipass-3.3.6"
-        ];
-      })
-      sources."fs.realpath-1.0.0"
-      sources."function-bind-1.1.1"
-      sources."gauge-3.0.2"
-      sources."get-caller-file-2.0.5"
-      sources."get-stream-6.0.1"
-      sources."glob-7.2.3"
-      sources."has-1.0.3"
-      sources."has-flag-4.0.0"
-      sources."has-unicode-2.0.1"
-      sources."highlight.js-10.7.3"
-      sources."http-proxy-agent-5.0.0"
-      sources."https-proxy-agent-5.0.1"
-      sources."iconv-lite-0.6.3"
-      sources."ieee754-1.2.1"
-      sources."immer-9.0.21"
-      sources."indent-string-4.0.0"
-      sources."inflight-1.0.6"
-      sources."inherits-2.0.4"
-      (sources."ink-3.2.0" // {
-        dependencies = [
-          sources."chalk-4.1.2"
-          sources."wrap-ansi-6.2.0"
-        ];
-      })
-      sources."ink-divider-3.0.0"
-      sources."ink-select-input-4.2.2"
-      sources."ink-spinner-4.0.3"
-      (sources."ink-text-input-4.0.3" // {
-        dependencies = [
-          sources."chalk-4.1.2"
-          sources."type-fest-0.15.1"
-        ];
-      })
-      (sources."inquirer-9.2.0" // {
-        dependencies = [
-          sources."ansi-escapes-6.2.0"
-          sources."ansi-regex-6.0.1"
-          sources."ansi-styles-6.2.1"
-          sources."cli-cursor-4.0.0"
-          sources."emoji-regex-9.2.2"
-          sources."escape-string-regexp-5.0.0"
-          sources."figures-5.0.0"
-          sources."restore-cursor-4.0.0"
-          sources."string-width-5.1.2"
-          sources."strip-ansi-7.0.1"
-          sources."type-fest-3.9.0"
-          sources."wrap-ansi-8.1.0"
-        ];
-      })
-      sources."is-ci-2.0.0"
-      sources."is-core-module-2.12.0"
-      sources."is-fullwidth-code-point-3.0.0"
-      sources."is-interactive-2.0.0"
-      sources."is-unicode-supported-1.3.0"
-      sources."js-sha3-0.8.0"
-      sources."js-tokens-4.0.0"
-      sources."lodash-4.17.21"
-      sources."lodash.isequal-4.5.0"
-      sources."log-symbols-5.1.0"
-      sources."loose-envify-1.4.0"
-      sources."lru-cache-6.0.0"
-      (sources."make-dir-3.1.0" // {
-        dependencies = [
-          sources."semver-6.3.0"
-        ];
-      })
-      sources."marked-4.3.0"
-      (sources."marked-terminal-5.1.1" // {
-        dependencies = [
-          sources."ansi-escapes-5.0.0"
-          sources."type-fest-1.4.0"
-        ];
-      })
-      sources."match-sorter-6.3.1"
-      sources."microseconds-0.2.0"
-      sources."mime-db-1.52.0"
-      sources."mime-types-2.1.35"
-      sources."mimic-fn-2.1.0"
-      sources."minimatch-3.1.2"
-      sources."minipass-4.2.8"
-      (sources."minizlib-2.1.2" // {
-        dependencies = [
-          sources."minipass-3.3.6"
-        ];
-      })
-      sources."mkdirp-1.0.4"
-      sources."module-details-from-path-1.0.3"
-      sources."ms-2.1.2"
-      sources."mute-stream-1.0.0"
-      sources."mz-2.7.0"
-      sources."nan-2.17.0"
-      sources."nano-time-1.0.0"
-      sources."node-emoji-1.11.0"
-      sources."node-fetch-2.6.9"
-      sources."node-gyp-build-4.6.0"
-      sources."nopt-5.0.0"
-      sources."npmlog-5.0.1"
-      sources."object-assign-4.1.1"
-      sources."oblivious-set-1.0.0"
-      sources."once-1.4.0"
-      sources."onetime-5.1.2"
-      (sources."ora-6.3.0" // {
-        dependencies = [
-          sources."ansi-regex-6.0.1"
-          sources."cli-cursor-4.0.0"
-          sources."restore-cursor-4.0.0"
-          sources."strip-ansi-7.0.1"
-        ];
-      })
-      sources."os-tmpdir-1.0.2"
-      sources."parse5-5.1.1"
-      (sources."parse5-htmlparser2-tree-adapter-6.0.1" // {
-        dependencies = [
-          sources."parse5-6.0.1"
-        ];
-      })
-      sources."patch-console-1.0.0"
-      sources."path-is-absolute-1.0.1"
-      sources."path-parse-1.0.7"
-      sources."prop-types-15.8.1"
-      sources."proxy-from-env-1.1.0"
-      sources."radash-9.5.0"
-      sources."react-17.0.2"
-      sources."react-devtools-core-4.27.6"
-      sources."react-dom-17.0.2"
-      sources."react-is-16.13.1"
-      sources."react-query-3.39.3"
-      sources."react-reconciler-0.26.2"
-      sources."readable-stream-3.6.2"
-      sources."redeyed-2.1.1"
-      sources."regenerator-runtime-0.13.11"
-      sources."remove-accents-0.4.2"
-      sources."require-directory-2.1.1"
-      sources."require-in-the-middle-5.2.0"
-      sources."resolve-1.22.3"
-      sources."restore-cursor-3.1.0"
-      sources."rimraf-3.0.2"
-      sources."run-async-2.4.1"
-      sources."rxjs-7.8.1"
-      sources."safe-buffer-5.2.1"
-      sources."safer-buffer-2.1.2"
-      sources."scheduler-0.20.2"
-      sources."semver-7.5.0"
-      sources."set-blocking-2.0.0"
-      sources."shell-quote-1.8.1"
-      sources."shimmer-1.2.1"
-      sources."signal-exit-3.0.7"
-      (sources."simple-update-notifier-1.1.0" // {
-        dependencies = [
-          sources."semver-7.0.0"
-        ];
-      })
-      sources."slice-ansi-3.0.0"
-      sources."stack-chain-1.3.7"
-      sources."stack-utils-2.0.6"
-      sources."stdin-discarder-0.1.0"
-      sources."string-width-4.2.3"
-      sources."string_decoder-1.3.0"
-      sources."strip-ansi-6.0.1"
-      sources."supports-color-7.2.0"
-      sources."supports-hyperlinks-2.3.0"
-      sources."supports-preserve-symlinks-flag-1.0.0"
-      sources."tar-6.1.13"
-      sources."thenify-3.3.1"
-      sources."thenify-all-1.6.0"
-      sources."through-2.3.8"
-      sources."tiny-invariant-1.3.1"
-      sources."tmp-0.0.33"
-      sources."tr46-0.0.3"
-      sources."ts-dedent-2.2.0"
-      sources."tslib-2.5.0"
-      sources."type-fest-0.12.0"
-      sources."unload-2.2.0"
-      sources."use-sync-external-store-1.2.0"
-      sources."use-zustand-0.0.1"
-      sources."utf-8-validate-5.0.10"
-      sources."util-deprecate-1.0.2"
-      sources."uuid-9.0.0"
-      sources."wcwidth-1.0.1"
-      sources."webidl-conversions-3.0.1"
-      sources."whatwg-url-5.0.0"
-      sources."wide-align-1.1.5"
-      sources."widest-line-3.1.0"
-      sources."wrap-ansi-7.0.0"
-      sources."wrappy-1.0.2"
-      sources."ws-7.5.9"
-      sources."y18n-5.0.8"
-      sources."yallist-4.0.0"
-      sources."yargs-16.2.0"
-      sources."yargs-parser-20.2.9"
-      sources."yoga-layout-prebuilt-1.10.0"
-      sources."zustand-4.3.7"
-    ];
-    buildInputs = globalBuildInputs;
-    meta = {
-      description = "A CLI experience for letting GitHub Copilot help you on the command line.";
-    };
-    production = true;
-    bypassCache = true;
-    reconstructLock = true;
-  };
   gitmoji-cli = nodeEnv.buildNodePackage {
     name = "gitmoji-cli";
     packageName = "gitmoji-cli";
diff --git a/pkgs/development/node-packages/overrides.nix b/pkgs/development/node-packages/overrides.nix
index a7e827fb163f..77bf8e3f8f22 100644
--- a/pkgs/development/node-packages/overrides.nix
+++ b/pkgs/development/node-packages/overrides.nix
@@ -39,6 +39,8 @@ final: prev: {
     ];
   };
 
+  "@githubnext/github-copilot-cli" = pkgs.github-copilot-cli;
+
   "@medable/mdctl-cli" = prev."@medable/mdctl-cli".override (oldAttrs: {
     nativeBuildInputs = with pkgs; with darwin.apple_sdk.frameworks; [
       glib
