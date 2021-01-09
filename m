From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_osmium-tool:_1.12.1_=E2=86=92_1.13.0,_libosmium?= =?utf-8?q?:_2.15.6_=E2=86=92_2.16.0,_pyosmium:_3.0.1_=E2=86=92_3.1.0?=
Date: Sat, 09 Jan 2021 12:42:57 +0000
Message-ID: <108813.c757146861@nixpkgs.nixlore.dev>
In-Reply-To: <108813@nixpkgs.nixlore.dev>
References: <108813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108813#issuecomment-757146861
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > * [x]  Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
> 
> Does it?
> 
> While unicode arrows (`→`) might look nicer, [`CONTRIBUTING.md`](https://github.com/NixOS/nixpkgs/blob/9ff1aa8d2ce70fa2c4417eab055d182623f98429/.github/CONTRIBUTING.md#submitting-changes) seems to mandate `->` in commit messages for version changes.
> 
> https://github.com/NixOS/nixpkgs/blob/9ff1aa8d2ce70fa2c4417eab055d182623f98429/.github/CONTRIBUTING.md#L14-L20

As far as I see, `→` is used quite often last time (among others by core committers):
```sh
$ git log --all --grep='→' | wc -l
15228
```
So, I guess it's acceptable de facto. @FRidh, @jonringer, @jtojnar what do you think?
