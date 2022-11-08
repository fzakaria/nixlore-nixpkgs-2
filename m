From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-arango: init at 7.5.1
Date: Tue, 08 Nov 2022 16:37:15 +0000
Message-ID: <193783.c1307503017@nixpkgs.nixlore.dev>
In-Reply-To: <193783@nixpkgs.nixlore.dev>
References: <193783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193783#issuecomment-1307503017
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 193783` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python310Packages.python-arango
- python39Packages.python-arango
```
error: builder for '/nix/store/7yw3hcnrpqzg76zcng2f8y1kgi1ib37z-python3.9-python-arango-7.5.1.drv' failed with exit code 3;
       last 10 log lines:
       > INTERNALERROR>   File "/build/source/arango/api.py", line 74, in _execute
       > INTERNALERROR>     return self._executor.execute(request, response_handler)
       > INTERNALERROR>   File "/build/source/arango/executor.py", line 64, in execute
       > INTERNALERROR>     resp = self._conn.send_request(request)
       > INTERNALERROR>   File "/build/source/arango/connection.py", line 446, in send_request
       > INTERNALERROR>     return self.process_request(host_index, request)
       > INTERNALERROR>   File "/build/source/arango/connection.py", line 154, in process_request
       > INTERNALERROR>     raise ConnectionAbortedError(
       > INTERNALERROR> ConnectionAbortedError: Can't connect to host(s) within limit (9)
       > /nix/store/6gqfxldwhp3sm2wr6r9piiyd0s8sjchh-pytest-check-hook/nix-support/setup-hook: line 53:   166 Illegal instruction     (core dumped) ICU_DATA=/nix/store/ya930rs3yx8cs7bqrxlc7pd8p7aics5n-arangodb-3.10.0/share/arangodb3 GLIBCXX_FORCE_NEW=1 TZ=UTC TZ_DATA=/nix/store/ya930rs3yx8cs7bqrxlc7pd8p7aics5n-arangodb-3.10.0/share/arangodb3/tzdata ARANGO_ROOT_PASSWORD=test /nix/store/ya930rs3yx8cs7bqrxlc7pd8p7aics5n-arangodb-3.10.0/bin/arangod --server.uid=$(id -u) --server.gid=$(id -g) --server.authentication=true --server.endpoint=http+tcp://127.0.0.1:8529 --server.descriptors-minimum=4096 --server.jwt-secret=secret --javascript.app-path=.nix-test/app --log.file=.nix-test/log --database.directory=.nix-test/data --foxx.api=false
```
