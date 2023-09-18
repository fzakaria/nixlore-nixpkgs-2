From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geos: add package tests
Date: Mon, 18 Sep 2023 21:45:32 +0000
Message-ID: <206059.r1632028647@nixpkgs.nixlore.dev>
In-Reply-To: <206059@nixpkgs.nixlore.dev>
References: <206059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206059#pullrequestreview-1632028647
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```sh
$ nix build -L .#geos.tests.geos
-nix-store-i26am192hwx5mfdb5hlmf45gc0fxdjnd-geos> POLYGON ((200 100, 100 100, 200 200, 200 100))
$ nix build -L .#geos.tests.pkg-config
check-pkg-config-geos> checking pkg-config module geos in /nix/store/i26am192hwx5mfdb5hlmf45gc0fxdjnd-geos-3.11.2
check-pkg-config-geos> ✅ pkg-config module geos exists and has version 3.11.2
```
LGTM, thanks!

Reviewed-by: sikmir <sikmir@users.noreply.github.com>
