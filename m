From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.transitions: 0.8.7 -> 0.8.8
Date: Wed, 07 Apr 2021 13:55:36 +0000
Message-ID: <118720.r630038931@nixpkgs.nixlore.dev>
In-Reply-To: <118720@nixpkgs.nixlore.dev>
References: <118720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118720#pullrequestreview-630038931
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/118720#issuecomment-814930807)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-118720/results/python38Packages.transitions/lib/python3.8/site-packages]$ python
Python 3.8.8 (default, Feb 19 2021, 11:04:50) 
[GCC 10.2.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> class Matter(object):
...     pass
... 
>>> lump = Matter()
>>> from transitions import Machine
>>> machine = Machine(model=lump, states=['solid', 'liquid', 'gas', 'plasma'], initial='solid')
>>> lump.state
'solid'
```

Change looks good to me.
