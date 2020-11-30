From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.green: 3.2.4 -> 3.2.5
Date: Mon, 30 Nov 2020 03:19:10 +0000
Message-ID: <105393.c735521531@nixpkgs.nixlore.dev>
In-Reply-To: <105393@nixpkgs.nixlore.dev>
References: <105393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105393#issuecomment-735521531
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For passExtensions.pass-audit tests hang on darwin:

```
[1/3/5 built, 5 copied (1.9/1.9 MiB), 0.5 MiB DL] building pass-audit-1.1 (checkPhase): EOFError
```

```
error: no commands supplied
usage: setup.py [global_opts] cmd1 [cmd1_opts] [cmd2 [cmd2_opts] ...]
   or: setup.py --help [cmd1 cmd2 ...]
   or: setup.py --help-commands
   or: setup.py cmd --help
```
