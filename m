From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xkcdpass: py2 -> py3, add manpage and run tests
Date: Mon, 25 Jan 2021 09:22:27 +0000
Message-ID: <110744.r575200391@nixpkgs.nixlore.dev>
In-Reply-To: <110744@nixpkgs.nixlore.dev>
References: <110744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110744#pullrequestreview-575200391
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

You need to change `pkgs/top-level/all-packages.nix`:
```diff
- xkcdpass = with pythonPackages; toPythonApplication xkcdpass;
+ xkcdpass = with python3Packages; toPythonApplication xkcdpass;
```
