From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixpkgs manual, doc Python: render interpreters in a table
Date: Thu, 03 Aug 2023 12:40:48 +0000
Message-ID: <246956.rc1283146120@nixpkgs.nixlore.dev>
In-Reply-To: <246956.patch.b80b5c35099f@nixpkgs.nixlore.dev>
References: <246956@nixpkgs.nixlore.dev> <246956.patch.b80b5c35099f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246956#discussion_r1283146120
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -997,13 +997,18 @@ and in this case the `python3` interpreter is automatically used.
> [...]
> -`python310`. The attribute `python` maps to `python2`. The PyPy interpreters
> -compatible with Python 2.7 and 3 are available as `pypy27` and `pypy3`, with
> -aliases `pypy2` mapping to `pypy27` and `pypy` mapping to `pypy2`. The Nix
> -expressions for the interpreters can be found in
> +| Packages   | Aliases         | Interpeters |
> +|------------|-----------------|------------|
> +| python27   | python2, python | CPython 2.7 |
> +| python38   | ` `             | CPython 3.8 |

```suggestion
| python38   |                 | CPython 3.8 |
```

What do we need these backticks for?
