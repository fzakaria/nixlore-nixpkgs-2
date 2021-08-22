From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lazygit: 0.28.2 -> 0.29
Date: Sun, 22 Aug 2021 07:00:17 +0000
Message-ID: <135185.r735545850@nixpkgs.nixlore.dev>
In-Reply-To: <135185@nixpkgs.nixlore.dev>
References: <135185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135185#pullrequestreview-735545850
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/135185#issuecomment-903226365)
- [ ] all depending packages build
- [x] tested on x86_64
```bash
...ew/pr-135185]$ ./results/lazygit/bin/lazygit -h
lazygit

  Flags: 
    -h --help               Displays help with available flag, subcommand, and positional value parameters.
    -p --path               Path of git repo. (equivalent to --work-tree=<path> --git-dir=<path>/.git/)
[...]
```
Change looks good to me. TUI works.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
