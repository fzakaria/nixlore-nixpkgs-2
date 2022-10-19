From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.pymavlink: 2.4.35 -> 2.4.37
Date: Wed, 19 Oct 2022 08:22:41 +0000
Message-ID: <196644.c1283618587@nixpkgs.nixlore.dev>
In-Reply-To: <196644@nixpkgs.nixlore.dev>
References: <196644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196644#issuecomment-1283618587
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mavexplorer fails to run after this update
```

[nix-shell:~/.cache/nixpkgs-review/pr-196644]$ ./results/mavproxy/bin/MAVExplorer.py 
Traceback (most recent call last):
  File "/nix/store/1gdfmd3bmm4khrnica46av7x23fz4l8w-MAVProxy-1.8.57/bin/.MAVExplorer.py-wrapped", line 33, in <module>
    from lxml import objectify
ImportError: cannot import name 'objectify' from 'lxml' (/nix/store/08pa4zf3db7ndarinc0bwa0x7gs3rhs7-python3.9-lxml-4.9.1/lib/python3.9/site-packages/lxml/__init__.py)
```
