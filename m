From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.pgcli: fix dependencies, add me as maintainer
Date: Mon, 01 Aug 2022 11:17:41 +0000
Message-ID: <184533.c1201064728@nixpkgs.nixlore.dev>
In-Reply-To: <184533@nixpkgs.nixlore.dev>
References: <184533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184533#issuecomment-1201064728
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

passes nixpkgs-review but on start I get results/pgcli/bin/pgcli
```
Traceback (most recent call last):
  File "/nix/store/ismbbg042chl3axpbk5g4qwcag9q513z-python3.10-pgcli-3.4.1/bin/.pgcli-wrapped", line 6, in <module>
    from pgcli.main import cli
  File "/nix/store/h8yg3zkkhdc3k8nvqs3x5yal35rmsn87-python3.9-pgcli-3.4.1/lib/python3.9/site-packages/pgcli/main.py", line 60, in <module>
    from .pgexecute import PGExecute
  File "/nix/store/h8yg3zkkhdc3k8nvqs3x5yal35rmsn87-python3.9-pgcli-3.4.1/lib/python3.9/site-packages/pgcli/pgexecute.py", line 6, in <module>
    import psycopg2
  File "/nix/store/wljzhdsklzbhbfivinmpxb5y71spmrjw-python3.9-psycopg2-2.9.3/lib/python3.9/site-packages/psycopg2/__init__.py", line 51, in <module>
    from psycopg2._psycopg import (                     # noqa
ModuleNotFoundError: No module named 'psycopg2._psycopg'
```
