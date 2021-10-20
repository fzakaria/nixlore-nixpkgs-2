From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.howdoi: 2.0.17 -> 2.0.19
Date: Wed, 20 Oct 2021 08:20:26 +0000
Message-ID: <142238.c947437810@nixpkgs.nixlore.dev>
In-Reply-To: <142238@nixpkgs.nixlore.dev>
References: <142238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142238#issuecomment-947437810
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`webob` is mentioned a test requirement of `pyquery` and not a [run-time dependency](https://github.com/gawel/pyquery/blob/master/setup.py#L68).

Local build seems to work for me:

```bash
...:~/nixpkgs]$ ./result/bin/howdoi 
usage: howdoi [-h] [-p POS] [-n NUM] [-a] [-l] [-c] [-x] [-C] [-j] [-v] [-e [ENGINE]] [--save] [--view] [--remove] [--empty] [QUERY ...]
```
