From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] apache-airflow: 2.3.4 -> 2.4.1
Date: Sun, 02 Oct 2022 19:26:03 +0000
Message-ID: <194113.c1264715150@nixpkgs.nixlore.dev>
In-Reply-To: <194113@nixpkgs.nixlore.dev>
References: <194113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194113#issuecomment-1264715150
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having trouble on darwin - `checkPhase` segfaults for me:

```
running install tests
2.4.1
DB: sqlite:////private/tmp/nix-build-python3.10-apache-airflow-2.4.1.drv-0/tmp.6cvgJHsjvz/unittests.db
[2022-10-02 19:23:11,831] {migration.py:204} INFO - Context impl SQLiteImpl.
[2022-10-02 19:23:11,832] {migration.py:207} INFO - Will assume non-transactional DDL.
INFO  [alembic.runtime.migration] Context impl SQLiteImpl.
INFO  [alembic.runtime.migration] Will assume non-transactional DDL.
/nix/store/jcgcp815vw82ggs16fgjgcxkyv6hwvhp-stdenv-darwin/setup: line 1413: 43262 Segmentation fault: 11  airflow db init
```

edit: appears ok on ofborg though :confused:
