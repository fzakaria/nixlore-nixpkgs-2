From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.knack: 0.7.2 -> 0.8.0
Date: Sat, 27 Mar 2021 08:50:37 +0000
Message-ID: <117753.r622633042@nixpkgs.nixlore.dev>
In-Reply-To: <117753@nixpkgs.nixlore.dev>
References: <117753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117753#pullrequestreview-622633042
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/117753#issuecomment-808692583)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-117753/results/python38Packages.knack/lib/python3.8/site-packages]$ python
Python 3.8.8 (default, Feb 19 2021, 11:04:50) 
[GCC 10.2.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> from knack import CLI, ArgumentsContext, CLICommandsLoader
>>> from knack.commands import CommandGroup
[...]
```

Update looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
