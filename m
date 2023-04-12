From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastly: 8.2.1 -> 8.2.4
Date: Wed, 12 Apr 2023 18:50:13 +0000
Message-ID: <225862.r1381916207@nixpkgs.nixlore.dev>
In-Reply-To: <225862@nixpkgs.nixlore.dev>
References: <225862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225862#pullrequestreview-1381916207
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

There are changes to `cli-config` upstream, we should update it:

```diff
--- cli-config	2023-04-12 20:48:31.592915568 +0200
+++ cli-config.latest	2023-04-12 20:48:37.638481101 +0200
@@ -4,8 +4,8 @@
 api_endpoint = "https://api.fastly.com"

 [language.go]
-tinygo_constraint = ">= 0.24.0-0"
-toolchain_constraint = ">= 1.17"
+tinygo_constraint = ">= 0.26.0-0"
+toolchain_constraint = ">= 1.18"

 [language.rust]
 toolchain_constraint = ">= 1.56.1"
```
