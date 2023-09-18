From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geos: fetch source code from GitHub
Date: Mon, 18 Sep 2023 21:10:51 +0000
Message-ID: <255970.c1724421470@nixpkgs.nixlore.dev>
In-Reply-To: <255970@nixpkgs.nixlore.dev>
References: <255970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255970#issuecomment-1724421470
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PR checked manually using following command:

```
./result/bin/geosop --explode --format wkt polygonize -a "MULTILINESTRING ((200 100, 100 100, 200 200), (200 200, 200 100), (200 200, 300 100, 200 100))"
POLYGON ((200 100, 100 100, 200 200, 200 100))
POLYGON ((200 100, 200 200, 300 100, 200 100))
```
