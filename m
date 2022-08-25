From: "RyanGibb" <RyanGibb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] `command-not-found` flake support
Date: Thu, 25 Aug 2022 10:46:29 +0000
Message-ID: <187894.c1227093301@nixpkgs.nixlore.dev>
In-Reply-To: <187894@nixpkgs.nixlore.dev>
References: <187894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187894#issuecomment-1227093301
X-GitHub-Login: RyanGibb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Example usage:
```
$ export NIX_AUTO_RUN=1 NIX_AUTO_RUN_FLAKE=1
$ hello -g hi
Select a package that provides 'hello':
  [1]: fltk
  [2]: fltk14
  [3]: hello
  [4]: mbedtls
Your choice [1-4]: 3
hi
```
