From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.cornice: 5.0.3 -> 5.1.0
Date: Thu, 18 Mar 2021 18:01:39 +0000
Message-ID: <113749.r615713755@nixpkgs.nixlore.dev>
In-Reply-To: <113749@nixpkgs.nixlore.dev>
References: <113749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113749#pullrequestreview-615713755
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/113749#issuecomment-802164670)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-113749/results/python38Packages.cornice/lib/python3.8/site-packages]$ python
Python 3.7.10 (default, Feb 16 2021, 02:11:57) 
[GCC 10.2.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> import cornice
>>> from cornice import Service
>>> _VALUES = {}
>>> values = Service(name='foo', path='/values/{value}', description="Cornice Demo")
[...]
...ew/pr-113749/results]$ pserve
You must give a config file
```

Update looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
