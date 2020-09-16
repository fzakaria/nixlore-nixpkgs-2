From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mbtileserver: init at 0.6.1
Date: Wed, 16 Sep 2020 10:14:03 +0000
Message-ID: <98032.c693310847@nixpkgs.nixlore.dev>
In-Reply-To: <98032@nixpkgs.nixlore.dev>
References: <98032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98032#issuecomment-693310847
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested OK against `world_cities` and `geography-class-png` test files from https://github.com/consbio/mbtileserver/tree/v0.6.1/mbtiles/testdata

```
PORT=7777 TILE_DIR=./testdata/ VERBOSE=true mbtileserve
# http://localhost:7777/services/geography-class-png/map
```
