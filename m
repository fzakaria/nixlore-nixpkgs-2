From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fit-trackee: init at 0.7.15
Date: Wed, 27 Sep 2023 13:06:26 +0000
Message-ID: <227869.c1737364383@nixpkgs.nixlore.dev>
In-Reply-To: <227869@nixpkgs.nixlore.dev>
References: <227869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227869#issuecomment-1737364383
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me, `fit-trackee` fails to build (at the end of the tests) with
```
================ 1079 passed, 977 warnings in 270.56s (0:04:30) ================
stopping postgresql
waiting for server to shut down....2023-09-27 13:04:09.038 UTC [1242] LOG:  received fast shutdown request
2023-09-27 13:04:09.043 UTC [1242] LOG:  aborting any active transactions
2023-09-27 13:04:09.044 UTC [1242] LOG:  background worker "logical replication launcher" (PID 1249) exited with exit code 1
2023-09-27 13:04:09.045 UTC [1244] LOG:  shutting down
........................................................... failed
pg_ctl: server does not shut down
```
