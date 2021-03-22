From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codeql: 2.4.5 -> 2.4.6
Date: Mon, 22 Mar 2021 12:09:23 +0000
Message-ID: <117171.r617447024@nixpkgs.nixlore.dev>
In-Reply-To: <117171@nixpkgs.nixlore.dev>
References: <117171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117171#pullrequestreview-617447024
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/117171#issuecomment-804012748)
- [ ] all depending packages build
- [x] tested on x86_64
```bash
...ew/pr-117171]$ ./results/codeql/bin/codeql query
Usage: codeql query <command> <argument>...
Compile and execute QL code.
Commands:
  compile    Compile or check QL code.
  run        Run a single query.
  format     Autoformat QL source code.
  decompile  [Plumbing] Read an intermediate representation of a compiled query from a .qlo file.
```
Update looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
