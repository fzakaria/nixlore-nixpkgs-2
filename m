From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geos: add package tests
Date: Wed, 14 Dec 2022 11:36:44 +0000
Message-ID: <206059.c1351088593@nixpkgs.nixlore.dev>
In-Reply-To: <206059@nixpkgs.nixlore.dev>
References: <206059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206059#issuecomment-1351088593
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PR tested manually by:

* building package tests
```
nix-build --check -A geos.tests

checking outputs of '/nix/store/5mfmfl9si6hzzjyvk62wx3ypv277arf6--nix-store-hijr50pn7c92kgphn3jv0rmp7560pwlx-geos-3.11.1-tests.drv'...
POLYGON ((200 100, 100 100, 200 200, 200 100))
/nix/store/8zk0bp498qh0d3am8qqynpq2fpbsvs06--nix-store-hijr50pn7c92kgphn3jv0rmp7560pwlx-geos-3.11.1-tests
```
