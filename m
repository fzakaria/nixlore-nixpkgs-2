From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] libav: mark as insecure
Date: Mon, 01 Feb 2021 14:59:18 +0000
Message-ID: <111330.c770919007@nixpkgs.nixlore.dev>
In-Reply-To: <111330@nixpkgs.nixlore.dev>
References: <111330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111330#issuecomment-770919007
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried running `keyfinder` and only get
```
$ KeyFinder
[1]    2610 abort (core dumped)  ./result/bin/KeyFinder
```
with `KeyFinder.log` containing
```
2021-02-01 15:59:04.015 Warning: Could not find the Qt platform plugin "xcb" in ""
2021-02-01 15:59:04.016 Fatal: This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.
```
So I suggest removing it completely.
