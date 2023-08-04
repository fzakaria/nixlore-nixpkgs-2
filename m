From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixpkgs manual, doc Python: render interpreters in a table
Date: Fri, 04 Aug 2023 15:27:26 +0000
Message-ID: <246956.rc1284564930@nixpkgs.nixlore.dev>
In-Reply-To: <246956.rc1283146120@nixpkgs.nixlore.dev>
References: <246956@nixpkgs.nixlore.dev> <246956.rc1283146120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246956#discussion_r1284564930
X-GitHub-Login: pennae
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

could you test your changes with the nrd patch applied and report results? just in case you've uncovered any other bugs as well.
