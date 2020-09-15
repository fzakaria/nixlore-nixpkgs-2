From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.bcrypt: use 3.1.x for python older than 3.6
Date: Tue, 15 Sep 2020 03:41:44 +0000
Message-ID: <97996.c692444024@nixpkgs.nixlore.dev>
In-Reply-To: <97996@nixpkgs.nixlore.dev>
References: <97996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97996#issuecomment-692444024
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

also, please disable python2Packages.trytond:
```
  Processing ./trytond-5.6.5-py2-none-any.whl
  ERROR: Package 'trytond' requires a different Python: 2.7.18 not in '>=3.5'
```
```
https://github.com/NixOS/nixpkgs/pull/97996
3 packages failed to build:
python27Packages.junos-eznc python27Packages.trackpy python27Packages.trytond
```
