From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python37Packages.tasklib: 2.2.0 -> 2.2.1
Date: Fri, 27 Nov 2020 18:45:56 +0000
Message-ID: <100497.c734950830@nixpkgs.nixlore.dev>
In-Reply-To: <100497@nixpkgs.nixlore.dev>
References: <100497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100497#issuecomment-734950830
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
builder for '/nix/store/hwamy5r4ilgd9nkl2zm42wa38cqx8qm1-python2.7-tasklib-2.2.1.drv' failed with exit code 1; last 10 log lines:                                                                 self.module)                                                                                                                                                                              File "/nix/store/vfd4wghhzz4afzxgwynsnbj9xzpkib4z-python-2.7.18/lib/python2.7/unittest/loader.py", line 130, in loadTestsFromNames
      suites = [self.loadTestsFromName(name, module) for name in names]
    File "/nix/store/vfd4wghhzz4afzxgwynsnbj9xzpkib4z-python-2.7.18/lib/python2.7/unittest/loader.py", line 91, in loadTestsFromName
      module = __import__('.'.join(parts_copy))
    File "/build/tasklib-2.2.1/tasklib/__init__.py", line 1, in <module>
      from .backends import TaskWarrior
    File "/build/tasklib-2.2.1/tasklib/backends.py", line 9, in <module>
      from functools import lru_cache
  ImportError: cannot import name lru_cache
cannot build derivation '/nix/store/piayl5bl8x7xp4qpzqz513dmgqn3v7jj-env.drv': 1 dependencies couldn't be built
```
Probably needs to be marked python3 only.
