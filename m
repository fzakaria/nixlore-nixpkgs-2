From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] souffle: 2.2 -> 2.3
Date: Sun, 21 Aug 2022 07:59:51 +0000
Message-ID: <183925.c1221493546@nixpkgs.nixlore.dev>
In-Reply-To: <183925@nixpkgs.nixlore.dev>
References: <183925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183925#issuecomment-1221493546
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@thoughtpolice Is this behavior intended?
```
[nix-shell:~/.cache/nixpkgs-review/pr-183925]$ ./results/souffle/bin/souffle-compile.py 
bash: ./results/souffle/bin/souffle-compile.py: /var/empty/bin/env: bad interpreter: No such file or directory
```
