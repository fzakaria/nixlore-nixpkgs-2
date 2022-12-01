From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312: init at 3.12.0a2
Date: Thu, 01 Dec 2022 01:39:22 +0000
Message-ID: <203468.c1333026727@nixpkgs.nixlore.dev>
In-Reply-To: <203468@nixpkgs.nixlore.dev>
References: <203468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203468#issuecomment-1333026727
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think mypy fails
``` 
building '/nix/store/h1mxdh3q0xyyv1050kg8zh4vlkxmmcx3-python3-3.12.0a2-site-prefix-mypy-test.drv'...
Traceback (most recent call last):
  File "/nix/store/gs577xybvzwb1329vkmf41hg8pc66pjp-python3.12-mypy-0.991/bin/.mypy-wrapped", line 6, in <module>
    from mypy.__main__ import console_entry
  File "/nix/store/mll363n6bpqhpcqma3six6rq4abjhz7p-python3-3.12.0a2-env/lib/python3.12/site-packages/mypy/__main__.py", line 9, in <module>
    from mypy.main import main, process_options
  File "mypy/main.py", line 215, in <module>
TypeError: type AugmentedHelpFormatter has the Py_TPFLAGS_MANAGED_DICT flag but tp_dictoffset is set
```
