From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [r20.03] pythonPackages.asyncpg: add patch for CVE-2020-17446
Date: Sun, 16 Aug 2020 12:43:55 +0000
Message-ID: <95518.c674522171@nixpkgs.nixlore.dev>
In-Reply-To: <95518@nixpkgs.nixlore.dev>
References: <95518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95518#issuecomment-674522171
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
builder for '/nix/store/0xh5sa93ka8ymhcf1s723i5ilh3syizr-python3.8-uvloop-0.14.0.drv' failed with exit code 1; last 10 log lines:
  tests/test_dealloc.py .
  tests/test_dns.py ....................s..............................
  tests/test_executors.py ....
  tests/test_pipes.py ..........
  tests/test_process.py ..............................................................
  tests/test_process_spawning.py .
  tests/test_regr1.py .
  tests/test_signals.py s...................
  tests/test_sockets.py ..............s............s.....
  client_loop: send disconnect: Broken pipe
cannot build derivation '/nix/store/1yfhfc2j85pd7mq61hah1pizndvxk10c-python3.8-asyncpg-0.20.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/08d1x8146bfcgw2dh5h9ijklrdafacpf-python3.8-uvicorn-0.11.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/kmh0m3brp3yp62rr404nhqfxgdgql50r-python3.8-databases-0.2.6.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/4fys5g6v9gchqan7jlq1n1p6bziyr8f2-python3.8-orm-0.1.5.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/yjqgl8w5hw2l03cc926m5v9d1bi8dapq-python3.8-starlette-0.12.9.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/n2qq7kv3vn8350byaxak68lbz86w0ha9-python3.8-fastapi-0.49.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/w5jd2rcqm0rq7di97khdm9xw3kn01152-env.drv': 5 dependencies couldn't be built
```

https://github.com/MagicStack/uvloop/issues/355#issue-661693002
