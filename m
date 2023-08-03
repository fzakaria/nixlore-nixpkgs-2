From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixpkgs manual, doc Python: render interpreters in a table
Date: Thu, 03 Aug 2023 12:41:44 +0000
Message-ID: <246956.rc1283147183@nixpkgs.nixlore.dev>
In-Reply-To: <246956.patch.b80b5c35099f@nixpkgs.nixlore.dev>
References: <246956@nixpkgs.nixlore.dev> <246956.patch.b80b5c35099f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246956#discussion_r1283147183
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -997,13 +997,18 @@ and in this case the `python3` interpreter is automatically used.
> [...]
> +| python27   | python2, python | CPython 2.7 |
> +| python38   | ` `             | CPython 3.8 |
> +| python39   | ` `             | CPython 3.9 |
> +| python310  | python3         | CPython 3.10 |
> +| python311  | ` `             | CPython 3.11 |
> +| python312  | ` `             | CPython 3.12 |
> +| pypy27     | pypy2, pypy     | PyPy2.7 |
> +| pypy3      | pypy2, pypy     | PyPy2.7 |

```suggestion
| pypy39     | pypy3           | PyPy 3.9 |
```
