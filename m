From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_libosmium:_2.19.0_=E2=86=92_2.20.0,_osmium-tool?= =?utf-8?q?:_1.15.0_=E2=86=92_1.16.0?=
Date: Sun, 24 Sep 2023 15:15:33 +0000
Message-ID: <256339.c1732594782@nixpkgs.nixlore.dev>
In-Reply-To: <256339@nixpkgs.nixlore.dev>
References: <256339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256339#issuecomment-1732594782
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In a pure shell:

```shell
$ osm2pgsql-replication
/usr/bin/env: 'python3': No such file or directory
```

Even with python in path it fails to find libraries
