From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beets: add flask with enableZero
Date: Sun, 06 Sep 2020 10:52:30 +0000
Message-ID: <91187.c687755301@nixpkgs.nixlore.dev>
In-Reply-To: <91187@nixpkgs.nixlore.dev>
References: <91187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91187#issuecomment-687755301
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds fine after merging master.

@lovesegfault How do you know that the zero plugin depends on flask?  I don't see any references in the source code:
```
$ rg flask -il
beetsplug/web/__init__.py
tox.ini
docs/changelog.rst
docs/plugins/web.rst
setup.py
beets/util/confit.py
```
