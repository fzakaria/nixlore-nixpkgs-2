From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_osm2pgsql:_1.9.0_=E2=86=92_1.9.2?=
Date: Sun, 24 Sep 2023 16:55:21 +0000
Message-ID: <256375.c1732619218@nixpkgs.nixlore.dev>
In-Reply-To: <256375@nixpkgs.nixlore.dev>
References: <256375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256375#issuecomment-1732619218
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`osm2pgsql-replication` requires `psycopg2` and `pyosmium`. But `pyosmium` is broken now, so let's wait for https://github.com/NixOS/nixpkgs/pull/256339 merged, it fixes `pyosmium`.
