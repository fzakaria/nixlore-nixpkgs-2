From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs-replicate: bump version 3.1.0
Date: Thu, 28 Sep 2023 14:48:41 +0000
Message-ID: <250845.c1739424232@nixpkgs.nixlore.dev>
In-Reply-To: <250845@nixpkgs.nixlore.dev>
References: <250845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250845#issuecomment-1739424232
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
zfs_replicate> Executing setuptoolsBuildPhase
zfs_replicate> Traceback (most recent call last):
zfs_replicate>   File "/build/zfs_replicate-3.1.4/nix_run_setup", line 8, in <module>
zfs_replicate>     exec(compile(getattr(tokenize, 'open', open)(__file__).read().replace('\\r\\n', '\\n'), __file__, 'exec'))
zfs_replicate>   File "/nix/store/pzf6dnxg8gf04xazzjdwarm7s03cbrgz-python3-3.10.12/lib/python3.10/tokenize.py", line 394, in open
zfs_replicate>     buffer = _builtin_open(filename, 'rb')
zfs_replicate> FileNotFoundError: [Errno 2] No such file or directory: 'setup.py'
```
