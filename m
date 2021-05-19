From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.envoy-reader: init at 0.19.0
Date: Wed, 19 May 2021 22:12:52 +0000
Message-ID: <123727.c844532669@nixpkgs.nixlore.dev>
In-Reply-To: <123727@nixpkgs.nixlore.dev>
References: <123727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123727#issuecomment-844532669
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
Traceback (most recent call last):
  File "/nix/store/pp3aa69gq6g21h6zbmzvb5525ybdq1gf-python3.8-ha-ffmpeg-3.0.2/lib/python3.8/site-packages/haffmpeg/core.py", line 136, in open
    self._proc = await self._loop.run_in_executor(None, proc_func)
  File "/nix/store/71kh64r972bfm9n4jfzvjk2mrmg8zlvl-python3-3.8.9/lib/python3.8/concurrent/futures/thread.py", line 57, in run
    result = self.fn(*self.args, **self.kwargs)
  File "/nix/store/71kh64r972bfm9n4jfzvjk2mrmg8zlvl-python3-3.8.9/lib/python3.8/subprocess.py", line 858, in __init__
    self._execute_child(args, executable, preexec_fn, close_fds,
  File "/nix/store/71kh64r972bfm9n4jfzvjk2mrmg8zlvl-python3-3.8.9/lib/python3.8/subprocess.py", line 1704, in _execute_child
    raise child_exception_type(errno_num, err_msg, err_filename)
FileNotFoundError: [Errno 2] No such file or directory: 'ffmpeg'
```
