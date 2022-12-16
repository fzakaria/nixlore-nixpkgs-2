From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geos: add package tests
Date: Fri, 16 Dec 2022 23:01:05 +0000
Message-ID: <206059.c1355755814@nixpkgs.nixlore.dev>
In-Reply-To: <206059@nixpkgs.nixlore.dev>
References: <206059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206059#issuecomment-1355755814
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On macOS:
```
nix build -L .#geos.tests.geos
-nix-store> POLYGON ((200 100, 100 100, 200 200, 200 100))
```
