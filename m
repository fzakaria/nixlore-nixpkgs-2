From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firejail: patches for CVE-2022-31214
Date: Wed, 08 Jun 2022 14:38:30 +0000
Message-ID: <176907.c1150008567@nixpkgs.nixlore.dev>
In-Reply-To: <176907@nixpkgs.nixlore.dev>
References: <176907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176907#issuecomment-1150008567
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wasn't able to reproduce the problem on the current firejail on NixOS using [firejoin.py](https://seclists.org/oss-sec/2022/q2/att-188/firejoin_py.bin)
```
$ ./firejoin.py
Traceback (most recent call last):
  File "/home/user/./firejoin.py", line 148, in <module>
    helper_proc, join_file = createHelperSandbox()
  File "/home/user/./firejoin.py", line 102, in createHelperSandbox
    with open(children) as cfd:
FileNotFoundError: [Errno 2] No such file or directory: '/proc/94174/task/94174/children'
```
