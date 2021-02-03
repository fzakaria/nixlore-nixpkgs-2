From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pylxd: init at 2.3.0
Date: Wed, 03 Feb 2021 17:14:54 +0000
Message-ID: <111728.r582602406@nixpkgs.nixlore.dev>
In-Reply-To: <111728@nixpkgs.nixlore.dev>
References: <111728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111728#pullrequestreview-582602406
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
- [x] `meta.platforms` is set
- [x] `meta.maintainers` is set
- [x] package build (see https://github.com/NixOS/nixpkgs/pull/111728#issuecomment-772648789)
- [ ] all depending packages build
- [x] library tested on x86_64
```bash
...ew/pr-111728/results/python38Packages.pylxd/lib/python3.8/site-packages]$ python
Python 3.7.9 (default, Aug 15 2020, 06:36:35) 
[GCC 10.2.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> import pylxd
>>> client = pylxd.Client()
>>> client = pylxd.Client(endpoint='http://192.168.1.192:8443')
[..]
pylxd.exceptions.ClientConnectionFailed: HTTPConnectionPool(host='192.168.1.192', port=8443): Max retries exceeded with url: /1.0 (Caused by NewConnectionError('<urllib3.connection.HTTPConnection object at 0x7ff49f35fe90>: Failed to establish a new connection: [Errno 110] Connection timed out'))
[...]
```
Looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
