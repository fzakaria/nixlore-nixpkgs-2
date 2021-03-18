From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.ajsonrpc: init at 1.1.0
Date: Thu, 18 Mar 2021 13:31:27 +0000
Message-ID: <116727.r615387215@nixpkgs.nixlore.dev>
In-Reply-To: <116727@nixpkgs.nixlore.dev>
References: <116727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116727#pullrequestreview-615387215
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package path fits guidelines
- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] `meta.description` is set and fits guidelines
- [x] `meta.license` fits upstream license
- [x] `meta.maintainers` is set
- [x] package built (see https://github.com/NixOS/nixpkgs/pull/116640#issuecomment-801477584)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-116727-1/results/python38Packages.ajsonrpc/lib/python3.8/site-packages]$ python
Python 3.8.8 (default, Feb 19 2021, 11:04:50) 
[GCC 10.2.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> import ajsonrpc
>>> d = ajsonrpc.Dispatcher({"sum": lambda a, b: a + b})
[...]
..ew/pr-116727-1]$ ./results/python38Packages.ajsonrpc/bin/async-json-rpc-server test.py --port=8888
```

Looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
