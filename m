From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.aiofiles: enable tests
Date: Thu, 26 Aug 2021 10:29:22 +0000
Message-ID: <135518.c906284938@nixpkgs.nixlore.dev>
In-Reply-To: <135518@nixpkgs.nixlore.dev>
References: <135518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135518#issuecomment-906284938
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Fails on macos 10.15:
> 
> ```
> builder for '/nix/store/6r2dz17p6ahmkaaavl5mg2ygxksk85m8-python3.9-aiofiles-0.7.0.drv' failed with exit code 1; last 10 log lines:
>               return
>       
>           try:
>   >           result = self.fn(*self.args, **self.kwargs)
>   E           OSError: [Errno 38] Socket operation on non-socket
>   
>   /nix/store/ha9svlp7cbvgibrz773nfrjn6phgfqyw-python3-3.9.6/lib/python3.9/concurrent/futures/thread.py:52: OSError
>   =========================== short test summary info ============================
>   FAILED tests/test_os.py::test_sendfile_file - OSError: [Errno 38] Socket oper...
>   ======================== 1 failed, 167 passed in 4.47s =========================
> ```

If anything else fails please open another PR.
