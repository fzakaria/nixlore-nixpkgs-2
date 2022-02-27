From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgcli: 3.3.1 -> 3.4.0
Date: Sun, 27 Feb 2022 20:17:00 +0000
Message-ID: <161292.r894541865@nixpkgs.nixlore.dev>
In-Reply-To: <161292@nixpkgs.nixlore.dev>
References: <161292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161292#pullrequestreview-894541865
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get an error trying to run it:
```session
$ ./results/pgcli/bin/pgcli --help
Traceback (most recent call last):
  File "/nix/store/sh6fhqmimbh6ixk18376xw0b00bvp8qk-pgcli-3.4.0/bin/.pgcli-wrapped", line 6, in <module>
    from pgcli.main import cli
  File "/nix/store/qikh6vrl9nskg2l0g8frlypwl6y8nsdm-pgcli-3.4.0/lib/python3.10/site-packages/pgcli/main.py", line 5, in <module>
    from pgspecial.namedqueries import NamedQueries
  File "/nix/store/zdw91059sfxpzybjfh9y0dh3yrjg9bk7-python3.10-pgspecial-1.13.0/lib/python3.10/site-packages/pgspecial/__init__.py", line 13, in <module>
    from . import iocommands
  File "/nix/store/zdw91059sfxpzybjfh9y0dh3yrjg9bk7-python3.10-pgspecial-1.13.0/lib/python3.10/site-packages/pgspecial/iocommands.py", line 10, in <module>
    import psycopg2
  File "/nix/store/j7si5ilg8bgi92rfj1d5jn8mmainx6hd-python3.10-psycopg2-2.9.3/lib/python3.10/site-packages/psycopg2/__init__.py", line 51, in <module>
    from psycopg2._psycopg import (                     # noqa
ModuleNotFoundError: No module named 'psycopg2._psycopg'
```
