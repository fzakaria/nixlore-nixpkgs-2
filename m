From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gllvm: 1.3.0 -> 1.3.1
Date: Fri, 30 Sep 2022 09:17:32 +0000
Message-ID: <193320.c1263323848@nixpkgs.nixlore.dev>
In-Reply-To: <193320@nixpkgs.nixlore.dev>
References: <193320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193320#issuecomment-1263323848
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does this require clang in runtime path?
```
[nix-shell:~/.cache/nixpkgs-review/pr-193320]$ ./results/gllvm/bin/gclang
ERROR:Failed to compile using given arguments:
clang []
exit status: exec: "clang": executable file not found in $PATH
```
