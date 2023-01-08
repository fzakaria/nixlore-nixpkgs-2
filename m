From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pypy{27,38,39}: refactor derivation
Date: Sun, 08 Jan 2023 20:10:07 +0000
Message-ID: <209675.r1239829477@nixpkgs.nixlore.dev>
In-Reply-To: <209675@nixpkgs.nixlore.dev>
References: <209675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209675#pullrequestreview-1239829477
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```
$ ls result/bin 
pypy3   pypy3.9

$ result/bin/pypy3
Python 3.9.16 (feeb267ead3e6771d3f2f49b83e1894839f64fb7, Jan 08 2023, 19:32:57)
[PyPy 7.3.11 with GCC Clang 11.1.0] on darwin
Type "help", "copyright", "credits" or "license" for more information.
>>>> 

$ result/bin/pypy3.9 
Python 3.9.16 (feeb267ead3e6771d3f2f49b83e1894839f64fb7, Jan 08 2023, 19:32:57)
[PyPy 7.3.11 with GCC Clang 11.1.0] on darwin
Type "help", "copyright", "credits" or "license" for more information.
>>>> 
```

Reviewed-by: wegank <wegank@users.noreply.github.com>
